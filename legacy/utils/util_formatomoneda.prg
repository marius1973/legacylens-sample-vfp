* util_formatomoneda.prg — formato de montos para reportes e impresion

FUNCTION FormatearMoneda
    LPARAMETERS tnMonto
    LOCAL lcResultado
    IF tnMonto < 0
        lcResultado = '(' + STR(ABS(tnMonto), 12, 2) + ')'
    ELSE
        lcResultado = STR(tnMonto, 12, 2)
    ENDIF
    RETURN lcResultado
ENDFUNC
