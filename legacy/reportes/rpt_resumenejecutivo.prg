* rpt_resumenejecutivo.prg — panel para gerencia, corre una vez por semana

PROCEDURE ReporteResumenEjecutivo
    LPARAMETERS tdFecha
    SELECT SUM(total) FROM factura_cabecera WHERE fecha = tdFecha AND anulada = .F.
    SELECT SUM(saldo) FROM clientes WHERE activo = .T.
    SELECT COUNT(*) FROM productos WHERE stock < stock_minimo
    ReporteVentasPorProducto(tdFecha, tdFecha)
    ReporteClientesMorosos()
ENDPROC
