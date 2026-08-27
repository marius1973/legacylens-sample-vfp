* cnt_validarpartidadoble.prg

FUNCTION ValidarPartidaDoble
    LPARAMETERS tnDebe, tnHaber
    RETURN (tnDebe == tnHaber)
ENDFUNC
