* cat_proveedores_alta.prg

PROCEDURE AltaProveedor
    LPARAMETERS tcRuc, tcNombre, tcContacto
    LOCAL llValido
    llValido = ValidarRUC(tcRuc)
    IF llValido
        INSERT INTO proveedores (ruc, nombre, contacto, activo) ;
            VALUES (tcRuc, tcNombre, tcContacto, .T.)
    ENDIF
    RETURN llValido
ENDPROC
