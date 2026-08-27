* =====================================================================
* vta_generarfactura.prg — GenerarFactura
*
* El procedimiento mas largo y mas anidado de todo el modulo de ventas.
* Encadena: cliente activo -> limite de credito -> stock disponible por
* cada linea -> producto activo -> descuento especial -> generacion de
* encabezado y detalle -> actualizacion de stock -> asiento contable.
* Cualquier cambio aqui toca facturacion, inventario y contabilidad a
* la vez — candidato natural a dividir antes de migrar.
* =====================================================================

PROCEDURE GenerarFactura
    LPARAMETERS tcCliente, tcProducto, tnCantidad, tcTipoCliente

    LOCAL llClienteOk, llCreditoOk, llStockOk, llProductoOk
    LOCAL lnSubtotal, lnTotal, lnStockDisponible, lcNumeroFactura

    llClienteOk = .F.
    llCreditoOk = .F.
    llStockOk = .F.
    llProductoOk = .F.

    * paso 1: el cliente debe existir y estar activo
    IF BuscarCliente(tcCliente)
        llClienteOk = .T.

        * paso 2: solo si el cliente es valido, revisamos el credito
        lnSubtotal = 0
        IF BuscarProducto(tcProducto)
            llProductoOk = .T.

            * paso 3: producto valido -> calculamos el subtotal preliminar
            lnSubtotal = CalcularSubtotal(tnCantidad, precio)

            IF ValidarLimiteCredito(tcCliente, lnSubtotal)
                llCreditoOk = .T.

                * paso 4: credito aprobado -> validamos stock disponible
                lnStockDisponible = ValidarStockMinimo(tcProducto)
                IF lnStockDisponible >= tnCantidad
                    llStockOk = .T.

                    * paso 5: todo aprobado -> aplicamos descuento por volumen si corresponde
                    IF tnCantidad > 100
                        lnSubtotal = AplicarDescuentoVolumen(lnSubtotal, 10)
                    ELSE
                        IF tnCantidad > 50
                            lnSubtotal = AplicarDescuentoVolumen(lnSubtotal, 5)
                        ENDIF
                    ENDIF

                ENDIF
            ENDIF
        ENDIF
    ENDIF

    IF llClienteOk .AND. llProductoOk .AND. llCreditoOk .AND. llStockOk
        lnTotal = CalcularImpuestos(lnSubtotal, tcTipoCliente)
        lcNumeroFactura = GenerarCodigo('FAC', 1)

        INSERT INTO factura_cabecera (numero, cliente, subtotal, total, fecha) ;
            VALUES (lcNumeroFactura, tcCliente, lnSubtotal, lnTotal, DATE())

        INSERT INTO factura_detalle (numero, producto, cantidad) ;
            VALUES (lcNumeroFactura, tcProducto, tnCantidad)

        UPDATE productos SET stock = stock - tnCantidad WHERE codigo = tcProducto

        GenerarAsientoContable(lcNumeroFactura, lnTotal)

        LogMensaje('VENTAS', 'Factura generada: ' + lcNumeroFactura)
        RETURN lcNumeroFactura
    ENDIF

    LogMensaje('VENTAS', 'Factura rechazada para cliente: ' + tcCliente)
    RETURN ''
ENDPROC
