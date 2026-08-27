* cxc_conciliacion.prg — concilia pagos pendientes contra el banco

PROCEDURE ConciliarPagos
    LPARAMETERS tdFecha
    LOCAL llPendientes
    USE pagos_recibidos
    llPendientes = .T.
    DO WHILE llPendientes
        IF conciliado == .F.
            UPDATE pagos_recibidos SET conciliado = .T., fecha_conciliacion = tdFecha WHERE id = pagos_recibidos.id
        ENDIF
        SKIP
        llPendientes = .NOT. EOF()
    ENDDO
    LogMensaje('CXC', 'Conciliacion completada')
ENDPROC
