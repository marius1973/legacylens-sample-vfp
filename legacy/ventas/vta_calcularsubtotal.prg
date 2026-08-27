* vta_calcularsubtotal.prg

FUNCTION CalcularSubtotal
    LPARAMETERS tnCantidad, tnPrecioUnitario
    RETURN ROUND(tnCantidad * tnPrecioUnitario, 2)
ENDFUNC
