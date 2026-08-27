* inv_validarminimo.prg

FUNCTION ValidarStockMinimo
    LPARAMETERS tcProducto
    LOCAL lnStock
    lnStock = 0
    IF BuscarProducto(tcProducto)
        lnStock = stock
    ENDIF
    RETURN lnStock
ENDFUNC
