* rpt_inventariovalorizado.prg

PROCEDURE ReporteInventarioValorizado
    SELECT codigo, descripcion, stock, costo_unitario FROM productos WHERE activo = .T.
    SCAN
        CalcularValorStock(stock, costo_unitario)
    ENDSCAN
ENDPROC
