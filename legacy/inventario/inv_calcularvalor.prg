* inv_calcularvalor.prg

FUNCTION CalcularValorStock
    LPARAMETERS tnCantidad, tnCostoUnitario
    LOCAL lnValor
    lnValor = tnCantidad * tnCostoUnitario
    IF lnValor > 10000
        lnValor = lnValor * 1.02
    ELSE
        lnValor = lnValor + 5
    ENDIF
    RETURN ROUND(lnValor, 2)
ENDFUNC
