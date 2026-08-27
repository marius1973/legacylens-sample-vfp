* cnt_reversarasiento.prg

PROCEDURE ReversarAsiento
    LPARAMETERS tcNumeroAsiento, tcMotivo
    LOCAL llExiste
    llExiste = .T.
    IF llExiste
        DELETE FROM asientos_detalle WHERE numero = tcNumeroAsiento
        INSERT INTO auditoria_reversion (numero, motivo, fecha) ;
            VALUES (tcNumeroAsiento, tcMotivo, DATE())
        LogMensaje('CONTABILIDAD', 'Asiento reversado: ' + tcNumeroAsiento)
    ENDIF
ENDPROC
