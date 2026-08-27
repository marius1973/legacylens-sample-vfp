* =====================================================================
* cxc_antiguedadsaldos.prg — ReporteAntiguedadSaldos
*
* Clasifica el saldo de cada cliente en buckets de antiguedad (0-30,
* 31-60, 61-90, 91-120, 120+), con una excepcion adicional para
* clientes "especiales" que tienen una politica de gracia distinta.
* El reporte que todo consultor de cobranzas pide primero, y el que
* nadie se atreve a tocar porque no hay documentacion de por que la
* regla de "cliente especial" quedo anidada asi.
* =====================================================================

PROCEDURE ReporteAntiguedadSaldos
    LPARAMETERS tdFechaCorte

    LOCAL lnSaldo, lnDiasVencido, lcBucket, llEsEspecial

    SELECT identificacion, tipo_cliente FROM clientes WHERE activo = .T.

    SCAN
        lnSaldo = CalcularSaldoCliente(identificacion)
        IF lnSaldo > 0
            lnDiasVencido = tdFechaCorte - fecha_ultima_factura
            llEsEspecial = (tipo_cliente == 'ESPECIAL')

            IF lnDiasVencido <= 30
                lcBucket = '0-30'
            ELSE
                IF lnDiasVencido <= 60
                    lcBucket = '31-60'
                ELSE
                    IF lnDiasVencido <= 90
                        lcBucket = '61-90'
                    ELSE
                        IF lnDiasVencido <= 120
                            IF llEsEspecial
                                IF lnSaldo < 5000
                                    lcBucket = '91-120 (gracia)'
                                ELSE
                                    lcBucket = '91-120'
                                ENDIF
                            ELSE
                                lcBucket = '91-120'
                            ENDIF
                        ELSE
                            IF llEsEspecial
                                EnviarRecordatorioPago(identificacion)
                            ENDIF
                            lcBucket = '120+'
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

            INSERT INTO reporte_antiguedad (cliente, saldo, bucket, fecha_corte) ;
                VALUES (identificacion, lnSaldo, lcBucket, tdFechaCorte)
        ENDIF
    ENDSCAN
ENDPROC
