* vta_validarcredito.prg

FUNCTION ValidarLimiteCredito
    LPARAMETERS tcIdentificacion, tnMontoNuevo
    LOCAL lnSaldoActual
    lnSaldoActual = CalcularSaldoCliente(tcIdentificacion)
    RETURN (BuscarCliente(tcIdentificacion) .AND. (lnSaldoActual + tnMontoNuevo) <= limite_credito)
ENDFUNC
