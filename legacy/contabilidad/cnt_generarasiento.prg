* cnt_generarasiento.prg — punto unico de generacion de asientos contables,
* llamado desde ventas, cxc y el cierre de mes

PROCEDURE GenerarAsientoContable
    LPARAMETERS tcReferencia, tnMonto
    LOCAL lcNumeroAsiento
    lcNumeroAsiento = GenerarCodigo('AST', 1)
    IF ValidarPartidaDoble(tnMonto, tnMonto)
        INSERT INTO asientos_contables (numero, referencia, monto, fecha) ;
            VALUES (lcNumeroAsiento, tcReferencia, tnMonto, DATE())
        INSERT INTO asientos_detalle (numero, cuenta, debe, haber) ;
            VALUES (lcNumeroAsiento, '1105', tnMonto, 0)
    ENDIF
    RETURN lcNumeroAsiento
ENDPROC
