# legacylens-sample-vfp

Proyecto de ejemplo — un mini-ERP de distribucion (catalogo, ventas,
inventario, cuentas por cobrar, contabilidad y reportes) escrito en el
subconjunto de Visual FoxPro que soporta [LegacyLens](https://github.com/TU_USUARIO/LegacyLens).

## Que es esto

**No es codigo de ningun cliente real.** Es un sistema legacy VFP
sintetico, escrito a mano para parecerse a lo que un consultor
encuentra de verdad en una distribuidora mediana: 44 modulos, 45
rutinas, una mayoria de utilidades y CRUDs triviales, y un puñado de
procedimientos que concentran casi todo el riesgo real de una
migracion (cierre de mes contable, generacion de factura, kardex de
inventario, antiguedad de saldos).

Sirve para dos cosas:

1. **Demo / marketing**: correr `legacylens scan` contra este repo
   produce un reporte real y verificable, no un numero inventado para
   una diapositiva.
2. **Fixture de regresion**: cubre a proposito los cuatro detectores
   de LegacyLens (SQL embebido, anidamiento profundo, rutinas largas,
   GOTO) y varios niveles de acoplamiento, asi que sirve para validar
   cambios en `LegacyLens.Metrics` / `LegacyLens.Detectors` /
   `LegacyLens.Scoring` contra un caso mas grande que un solo archivo.

## Como correrlo

Clona este repo como hermano de `LegacyLens` y `legacybridge`
(la CLI depende de rutas relativas entre los tres):

```
Github/
  LegacyLens/
  legacybridge/
  legacylens-sample-vfp/   <- este repo
```

Luego, desde `LegacyLens/src/LegacyLens.Cli`:

```
dotnet run -- scan ../../../legacylens-sample-vfp/legacy --output metrics.json
```

## El resultado (corrida real, 2026-08-27)

```
Scanned 44 file(s), 45 routine(s), 0 file(s) failed to parse.
```

- **38** hallazgos de SQL embebido, **4** de anidamiento profundo, **3**
  de rutinas demasiado largas, **2** de GOTO/GO (marcados como
  severidad baja — en VFP casi siempre es navegacion de registros, no
  control de flujo; el detector lo dice explicitamente en vez de
  inflar el hallazgo).
- Los **4** procedimientos mas riesgosos —`GenerarFactura`,
  `ActualizarKardex`, `CerrarMesContable` y `ReporteAntiguedadSaldos`—
  concentran por si solos cerca del **36%** del riesgo total de todo
  el sistema.
- **21 de 45 rutinas (menos de la mitad del codigo) concentran el 76%
  del riesgo total** (objetivo configurado: 75%) — la frase literal
  que imprime la CLI, no un redondeo de marketing.
- Esfuerzo total estimado con la tabla de referencia por defecto:
  **111 horas**.

El reporte completo (JSON) de esta corrida esta en
[`reports/ejemplo-scan.json`](reports/ejemplo-scan.json).

## Estructura

```
legacy/
  utils/          — helpers de formato/validacion, sin SQL, complejidad minima
  catalogo/       — altas y consultas de productos, clientes, proveedores
  ventas/         — facturacion (incluye GenerarFactura, el mas anidado del set)
  inventario/     — valorizacion, kardex, alertas de stock
  cxc/            — cobranza, pagos, antiguedad de saldos
  contabilidad/   — asientos contables y cierre de mes
  reportes/       — reportes gerenciales (mayormente SELECT embebidos)
```

## Honestidad ante todo

Los numeros de arriba son reales para *este* repo sintetico — no son
una promesa de lo que va a salir al escanear un sistema real. El
punto de este proyecto es mostrar que el formulario de riesgo es
reproducible y verificable, no vender una cifra.
