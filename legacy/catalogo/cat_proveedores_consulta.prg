* cat_proveedores_consulta.prg

FUNCTION BuscarProveedor
    LPARAMETERS tcRuc
    SELECT * FROM proveedores WHERE ruc = tcRuc
    RETURN FOUND()
ENDFUNC
