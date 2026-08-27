* inv_revaluarstock.prg — recalcula el valor de todo el stock, corre a fin de mes

PROCEDURE RevaluarStockMensual
    USE productos
    SCAN FOR stock > 0
        REPLACE valor_total WITH CalcularValorStock(stock, costo_unitario)
        UPDATE auditoria_inventario SET ultima_revaluacion = DATE() WHERE producto_id = productos.id
        INSERT INTO historico_valorizacion (producto, valor, fecha) ;
            VALUES (productos.codigo, valor_total, DATE())
    ENDSCAN
    LogMensaje('INVENTARIO', 'Revaluacion mensual completada')
ENDPROC
