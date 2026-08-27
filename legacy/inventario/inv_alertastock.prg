* inv_alertastock.prg

PROCEDURE GenerarAlertaStock
    LPARAMETERS tcProducto
    SELECT codigo, descripcion, stock FROM productos ;
        WHERE codigo = tcProducto AND stock < stock_minimo
    LogMensaje('INVENTARIO', 'Alerta de stock bajo: ' + tcProducto)
ENDPROC
