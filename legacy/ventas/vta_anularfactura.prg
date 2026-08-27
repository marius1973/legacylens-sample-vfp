* vta_anularfactura.prg

PROCEDURE AnularFactura
    LPARAMETERS tcNumeroFactura, tcMotivo, tnTotalOriginal
    IF LEN(ALLTRIM(tcMotivo)) > 0
        UPDATE factura_cabecera SET anulada = .T., motivo_anulacion = tcMotivo WHERE numero = tcNumeroFactura
        GenerarNotaCredito(tcNumeroFactura, tnTotalOriginal)
    ENDIF
ENDPROC
