* inv_aplicardescuento.prg

FUNCTION AplicarDescuentoVolumen
    LPARAMETERS tnMonto, tnPorcentaje
    LOCAL lnResultado
    IF tnPorcentaje > 50
        tnPorcentaje = 50
    ENDIF
    lnResultado = tnMonto - (tnMonto * tnPorcentaje / 100)
    RETURN lnResultado
ENDFUNC
