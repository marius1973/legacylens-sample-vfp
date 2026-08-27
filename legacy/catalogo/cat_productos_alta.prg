* cat_productos_alta.prg — alta de producto en el catalogo

PROCEDURE AltaProducto
    LPARAMETERS tcCodigo, tcDescripcion, tnPrecio, tcCategoria
    LOCAL llOk
    llOk = (LEN(ALLTRIM(tcCodigo)) > 0 .AND. tnPrecio > 0 .AND. ValidarCategoria(tcCategoria))
    IF llOk
        INSERT INTO productos (codigo, descripcion, precio, categoria, activo) ;
            VALUES (tcCodigo, tcDescripcion, tnPrecio, tcCategoria, .T.)
    ENDIF
    RETURN llOk
ENDPROC
