* util_generarcodigo.prg — genera un consecutivo simple con prefijo

FUNCTION GenerarCodigo
    LPARAMETERS tcPrefijo, tnConsecutivo
    LOCAL lcCodigo
    lcCodigo = tcPrefijo + '-' + STR(tnConsecutivo, 6)
    RETURN lcCodigo
ENDFUNC
