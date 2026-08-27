* cat_clientes_consulta.prg

FUNCTION BuscarCliente
    LPARAMETERS tcIdentificacion
    SELECT * FROM clientes WHERE identificacion = tcIdentificacion
    RETURN FOUND()
ENDFUNC
