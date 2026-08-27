* util_validarcedula.prg — validacion basica de cedula (persona natural)

FUNCTION ValidarCedula
    LPARAMETERS tcCedula
    RETURN (LEN(ALLTRIM(tcCedula)) == 10 .AND. EsNumero(tcCedula))
ENDFUNC
