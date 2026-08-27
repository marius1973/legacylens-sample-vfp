* =====================================================================
* inv_kardex.prg — ActualizarKardex
*
* Registra cualquier movimiento de inventario (entrada, salida, ajuste
* o devolucion) contra el kardex del producto. Escrito en el estilo
* tipico de un sistema VFP de 20 anios: una rama por cada tipo de
* movimiento, cada una con su propia validacion anidada, y algunas
* lineas de navegacion de registros heredadas de una version anterior
* en dBase que nadie termino de limpiar.
* =====================================================================

PROCEDURE ActualizarKardex
    LPARAMETERS tcProducto, tcTipoMovimiento, tnCantidad, tcReferencia

    LOCAL lnStockActual, lnStockNuevo, llMovimientoValido

    llMovimientoValido = .F.
    USE stock_actual

    GOTO TOP
    IF tcTipoMovimiento == 'ENTRADA'
        IF BuscarProducto(tcProducto)
            IF tnCantidad > 0
                lnStockActual = ValidarStockMinimo(tcProducto)
                lnStockNuevo = lnStockActual + tnCantidad
                llMovimientoValido = .T.
            ENDIF
        ENDIF
    ELSE
        IF tcTipoMovimiento == 'SALIDA'
            IF BuscarProducto(tcProducto)
                lnStockActual = ValidarStockMinimo(tcProducto)
                IF lnStockActual >= tnCantidad
                    IF tnCantidad > 0
                        lnStockNuevo = lnStockActual - tnCantidad
                        llMovimientoValido = .T.
                    ENDIF
                ELSE
                    GenerarAlertaStock(tcProducto)
                ENDIF
            ENDIF
        ELSE
            IF tcTipoMovimiento == 'AJUSTE'
                lnStockActual = ValidarStockMinimo(tcProducto)
                IF tnCantidad >= 0
                    lnStockNuevo = tnCantidad
                    llMovimientoValido = .T.
                ELSE
                    LogMensaje('INVENTARIO', 'Ajuste negativo rechazado: ' + tcProducto)
                ENDIF
            ELSE
                IF tcTipoMovimiento == 'DEVOLUCION'
                    IF BuscarProducto(tcProducto)
                        lnStockActual = ValidarStockMinimo(tcProducto)
                        lnStockNuevo = lnStockActual + tnCantidad
                        llMovimientoValido = .T.
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDIF

    IF llMovimientoValido
        UPDATE stock_actual SET cantidad = lnStockNuevo WHERE producto = tcProducto
        INSERT INTO kardex_detalle (producto, tipo, cantidad, referencia, fecha) ;
            VALUES (tcProducto, tcTipoMovimiento, tnCantidad, tcReferencia, DATE())
        CalcularValorStock(lnStockNuevo, 0)
        LogMensaje('INVENTARIO', 'Kardex actualizado: ' + tcProducto)
    ELSE
        LogMensaje('INVENTARIO', 'Movimiento rechazado: ' + tcProducto + ' / ' + tcTipoMovimiento)
    ENDIF

    GOTO BOTTOM
ENDPROC
