* rpt_clientesmorosos.prg

PROCEDURE ReporteClientesMorosos
    SELECT identificacion, nombre FROM clientes WHERE activo = .T.
    SCAN
        CalcularSaldoCliente(identificacion)
    ENDSCAN
ENDPROC
