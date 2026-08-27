* util_limpiartexto.prg — quita espacios y caracteres de control comunes

FUNCTION LimpiarTexto
    LPARAMETERS tcTexto
    LOCAL lcLimpio
    lcLimpio = ALLTRIM(tcTexto)
    lcLimpio = CHRTRAN(lcLimpio, CHR(9), ' ')
    RETURN lcLimpio
ENDFUNC
