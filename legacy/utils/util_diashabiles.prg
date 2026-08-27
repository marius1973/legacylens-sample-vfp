* util_diashabiles.prg — cuenta dias habiles entre dos fechas (aprox, sin feriados)

FUNCTION DiasHabiles
    LPARAMETERS tdInicio, tdFin
    LOCAL lnDias, ldActual, lnHabiles
    lnHabiles = 0
    ldActual = tdInicio
    FOR lnDias = 1 TO (tdFin - tdInicio)
        IF DOW(ldActual) <> 1 .AND. DOW(ldActual) <> 7
            lnHabiles = lnHabiles + 1
        ENDIF
        ldActual = ldActual + 1
    ENDFOR
    RETURN lnHabiles
ENDFUNC
