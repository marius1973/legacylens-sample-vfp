* vta_reportediario.prg

PROCEDURE ReporteVentasDiario
    LPARAMETERS tdFecha
    SELECT cliente, SUM(total) FROM factura_cabecera ;
        WHERE fecha = tdFecha AND anulada = .F. ;
        GROUP BY cliente ;
        ORDER BY 2 DESC
ENDPROC
