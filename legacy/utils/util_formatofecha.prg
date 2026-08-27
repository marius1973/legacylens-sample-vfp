* util_formatofecha.prg — utilidades de formato de fecha

FUNCTION FormatearFecha
    LPARAMETERS tdFecha
    LOCAL lcResultado
    lcResultado = STR(MONTH(tdFecha)) + '/' + STR(DAY(tdFecha)) + '/' + STR(YEAR(tdFecha))
    RETURN lcResultado
ENDFUNC
