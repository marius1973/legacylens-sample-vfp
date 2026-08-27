* cxc_registrarpago.prg

PROCEDURE RegistrarPago
    LPARAMETERS tcCliente, tnMonto, tcFormaPago
    IF BuscarCliente(tcCliente) .AND. tnMonto > 0
        INSERT INTO pagos_recibidos (cliente, monto, forma_pago, fecha) ;
            VALUES (tcCliente, tnMonto, tcFormaPago, DATE())
        UPDATE clientes SET saldo = saldo - tnMonto WHERE identificacion = tcCliente
        GenerarAsientoContable(tcCliente, tnMonto)
    ENDIF
ENDPROC
