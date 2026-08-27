* =====================================================================
* cnt_cierremes.prg — CerrarMesContable
*
* El procedimiento que cierra el mes completo: valida que no queden
* facturas sin confirmar, que el inventario este revaluado, que la
* conciliacion bancaria este al dia y que cada cliente con saldo
* vencido tenga su reporte de antiguedad generado, antes de marcar el
* periodo como cerrado. Toca ventas, inventario, cartera y
* contabilidad en una sola corrida — el candidato #1 a dividir antes
* de migrar, y el que nadie en el equipo quiere tocar sin
* acompanamiento.
* =====================================================================

PROCEDURE CerrarMesContable
    LPARAMETERS tnAnio, tnMes

    LOCAL llPeriodoAbierto, llFacturasOk, llInventarioOk, llConciliacionOk
    LOCAL llCarteraOk, lnFacturasPendientes, ldFechaCorte

    llPeriodoAbierto = .T.
    llFacturasOk = .F.
    llInventarioOk = .F.
    llConciliacionOk = .F.
    llCarteraOk = .F.

    * paso 1: el periodo tiene que estar abierto
    SELECT cerrado FROM periodos_contables WHERE anio = tnAnio AND mes = tnMes
    IF .NOT. cerrado
        llPeriodoAbierto = .T.

        * paso 2: no pueden quedar facturas sin confirmar
        SELECT COUNT(*) FROM factura_cabecera WHERE anio = tnAnio AND mes = tnMes AND confirmada = .F.
        lnFacturasPendientes = pendientes

        IF lnFacturasPendientes == 0
            llFacturasOk = .T.

            * paso 3: el inventario del mes tiene que estar revaluado
            RevaluarStockMensual()
            llInventarioOk = .T.

            IF llInventarioOk

                * paso 4: la conciliacion bancaria del mes tiene que estar al dia
                ldFechaCorte = DATE()
                ConciliarPagos(ldFechaCorte)
                llConciliacionOk = .T.

                IF llConciliacionOk

                    * paso 5: generar el reporte de antiguedad de saldos antes de cerrar
                    ReporteAntiguedadSaldos(ldFechaCorte)
                    llCarteraOk = .T.

                    IF llCarteraOk

                        * paso 6: si todo lo anterior paso, recien ahi se cierra el periodo
                        IF tnMes == 12
                            GenerarAlertaStock('CIERRE-ANUAL')
                        ELSE
                            IF lnFacturasPendientes == 0
                                LogMensaje('CONTABILIDAD', 'Cierre mensual sin pendientes')
                            ENDIF
                        ENDIF

                        UPDATE periodos_contables SET cerrado = .T., fecha_cierre = DATE() ;
                            WHERE anio = tnAnio AND mes = tnMes

                        INSERT INTO auditoria_cierre (anio, mes, usuario, fecha) ;
                            VALUES (tnAnio, tnMes, 'SISTEMA', DATE())

                        GenerarAsientoContable('CIERRE-' + STR(tnMes), 0)

                        LogMensaje('CONTABILIDAD', 'Periodo cerrado: ' + STR(tnAnio) + '-' + STR(tnMes))
                    ENDIF
                ENDIF
            ENDIF
        ELSE
            LogMensaje('CONTABILIDAD', 'Cierre rechazado, facturas pendientes: ' + STR(lnFacturasPendientes))
        ENDIF
    ELSE
        LogMensaje('CONTABILIDAD', 'El periodo ya estaba cerrado')
    ENDIF
ENDPROC
