* cat_clientes_alta.prg — alta de cliente, valida cedula o RUC segun tipo

PROCEDURE AltaCliente
    LPARAMETERS tcIdentificacion, tcNombre, tcTipo, tnLimiteCredito
    LOCAL llValido
    llValido = .F.
    IF tcTipo == 'NATURAL'
        llValido = ValidarCedula(tcIdentificacion)
    ELSE
        llValido = ValidarRUC(tcIdentificacion)
    ENDIF
    IF llValido
        INSERT INTO clientes (identificacion, nombre, tipo, limite_credito, activo) ;
            VALUES (tcIdentificacion, tcNombre, tcTipo, tnLimiteCredito, .T.)
        LogMensaje('CATALOGO', 'Cliente creado: ' + tcIdentificacion)
    ENDIF
    RETURN llValido
ENDPROC
