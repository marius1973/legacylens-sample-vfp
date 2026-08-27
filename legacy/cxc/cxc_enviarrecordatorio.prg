* cxc_enviarrecordatorio.prg

PROCEDURE EnviarRecordatorioPago
    LPARAMETERS tcCliente
    RETURN (CalcularSaldoCliente(tcCliente) > 0)
ENDPROC
