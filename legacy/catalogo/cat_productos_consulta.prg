* cat_productos_consulta.prg

FUNCTION BuscarProducto
    LPARAMETERS tcCodigo
    SELECT * FROM productos WHERE codigo = tcCodigo AND activo = .T.
    RETURN FOUND()
ENDFUNC
