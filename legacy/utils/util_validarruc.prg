* util_validarruc.prg — validacion basica de RUC (persona juridica)

FUNCTION ValidarRUC
    LPARAMETERS tcRuc
    RETURN (LEN(ALLTRIM(tcRuc)) == 13 .AND. EsNumero(tcRuc))
ENDFUNC
