* util_logmensaje.prg — bitacora simple a archivo de texto

PROCEDURE LogMensaje
    LPARAMETERS tcModulo, tcMensaje
    LOCAL lcLinea
    lcLinea = FormatearFecha(DATE()) + ' [' + tcModulo + '] ' + tcMensaje
ENDPROC
