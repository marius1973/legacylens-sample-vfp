* cat_productos_baja.prg — baja logica de producto (no elimina el registro)

PROCEDURE BajaProducto
    LPARAMETERS tcCodigo
    REPLACE activo WITH .F. IN productos
ENDPROC
