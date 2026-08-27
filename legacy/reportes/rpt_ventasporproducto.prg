* rpt_ventasporproducto.prg

PROCEDURE ReporteVentasPorProducto
    LPARAMETERS tdInicio, tdFin
    SELECT producto, SUM(cantidad) FROM factura_detalle ;
        WHERE fecha BETWEEN tdInicio AND tdFin ;
        GROUP BY producto ;
        ORDER BY 2 DESC
ENDPROC
