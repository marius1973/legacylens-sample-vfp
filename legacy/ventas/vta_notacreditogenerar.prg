* vta_notacreditogenerar.prg

PROCEDURE GenerarNotaCredito
    LPARAMETERS tcNumeroFacturaOrigen, tnMonto
    LOCAL lcNumeroNota
    lcNumeroNota = GenerarCodigo('NC', 1)
    INSERT INTO nota_credito (numero, factura_origen, monto, fecha) ;
        VALUES (lcNumeroNota, tcNumeroFacturaOrigen, tnMonto, DATE())
    GenerarAsientoContable(lcNumeroNota, -tnMonto)
    RETURN lcNumeroNota
ENDPROC
