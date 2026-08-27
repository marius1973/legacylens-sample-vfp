* vta_calcularimpuestos.prg — IVA general + retencion segun tipo de cliente

FUNCTION CalcularImpuestos
    LPARAMETERS tnSubtotal, tcTipoCliente
    LOCAL lnIva, lnRetencion, lnTotal
    lnIva = ROUND(tnSubtotal * 0.15, 2)
    lnRetencion = 0
    IF tcTipoCliente == 'CORPORATIVO'
        IF tnSubtotal > 1000
            lnRetencion = ROUND(tnSubtotal * 0.02, 2)
        ELSE
            lnRetencion = ROUND(tnSubtotal * 0.01, 2)
        ENDIF
    ELSE
        IF tnSubtotal > 5000
            lnRetencion = ROUND(tnSubtotal * 0.01, 2)
        ENDIF
    ENDIF
    lnTotal = tnSubtotal + lnIva - lnRetencion
    RETURN lnTotal
ENDFUNC
