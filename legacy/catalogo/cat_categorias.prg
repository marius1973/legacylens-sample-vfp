* cat_categorias.prg — catalogo fijo de categorias de producto

FUNCTION ValidarCategoria
    LPARAMETERS tcCategoria
    LOCAL llValida
    llValida = .F.
    IF tcCategoria == 'ABARROTES' .OR. tcCategoria == 'LIMPIEZA' .OR. tcCategoria == 'FERRETERIA'
        llValida = .T.
    ENDIF
    RETURN llValida
ENDFUNC

PROCEDURE ListarCategorias
    SELECT DISTINCT categoria FROM productos ORDER BY categoria
ENDPROC
