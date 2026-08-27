* cxc_calcularsaldo.prg

FUNCTION CalcularSaldoCliente
    LPARAMETERS tcCliente
    SELECT SUM(total) FROM factura_cabecera WHERE cliente = tcCliente AND anulada = .F.
    RETURN saldo
ENDFUNC
