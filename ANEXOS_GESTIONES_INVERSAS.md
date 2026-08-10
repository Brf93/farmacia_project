# Propuesta: separar las gestiones inversas del flujo lineal

> Analisis del 2026-08-10. **Propuesta para revisar, nada aplicado.**

## Criterio

El **flujo lineal** es: comprar insumos → recibir → stock → vender → facturar.
Los **anexos** son las gestiones que revierten o corrigen ese flujo: devoluciones, reembolsos, reingresos al stock, notas de credito/debito y cancelaciones.

## Resultado

| Bloque | Tablas |
|---|---|
| **Flujo lineal** | **118** |
| Anexos (gestiones inversas) | 36 |
| Otros modulos (Envios, EAV, Reportes, Autorizaciones) | 18 |
| Total | 172 |

**Validado por script: el flujo lineal no tiene ni una FK hacia los anexos.** Es autonomo.

---

## Los 6 anexos

### A · Devolucion del cliente (5)
`DevolucionesSolicitadas`, `DevolucionesRealizadas`, `DetallesDevolucionVenta`, `HistorialesDevolucionesVentas`, `MotivosDevoluciones`

Entra por `DevolucionesSolicitadas` → `Ventas` + `Gestiones`.

### B · Devolucion al proveedor (4)
`SolicitudesDevoluciones`, `DetallesDevoluciones`, `MotivosRemitosDevoluciones`, `HistorialesDevoluciones`

Entra por `SolicitudesDevoluciones` → `remitos`. **Es un flujo distinto del A**, aunque los nombres no lo dejen claro.

### C · Rechazo y reingreso de stock (8)
`IngresosDevoluciones`, `DetalleIngresosDevolucion`, `HistorialIngresosDevoluciones`, `validacionesReIngreso`, `rechazosStock`, `reingresosStock`, `StockRechazados`, `LotesRechazados`

### D · Reembolsos (6)
`ReembolsosSolicitados`, `ReembolsosRealizados`, `DetallesReembolsos`, `MetodosReembolsos`, `motivosReembolsos`, `HistorialesReembolsos`

**Requiere el anexo E** (`ReembolsosRealizados.idNotaCredito` → `NotasComerciales`).

### E · Notas de credito y debito (7)
`NotasComerciales`, `TiposDeNota`, `MotivosNotas`, `estadosNota`, `HistorialesNotasComerciales`, `notasCredito`, `notasDebito`

Solo del lado **cliente**: ambas apuntan a `Facturas`, que es factura de venta.

### F · Cancelacion de orden de compra (5)
`Cancelaciones`, `MotivosCancelaciones`, `HistorialesCancelaciones`, `DetallesCancelaciones`, `MotivosOCCancel`

### Z · Compartida (1)
`EstadosGestiones` — la usan los historiales de A, B, C, D y F. **Ninguna tabla del flujo lineal la usa** (Pedidos tiene `EstadosPedidos`, Ventas tiene `EstadosVentas`).

## Orden de instalacion

```
FLUJO LINEAL (118)
  |- EstadosGestiones (compartida por los anexos)
       |- A Devolucion cliente
       |- B Devolucion proveedor
       |- C Rechazo/reingreso stock
       |- F Cancelacion OC
       |- E Notas credito/debito
             |- D Reembolsos
```

---

## Problemas a revisar antes de decidir

### 1. El anexo C mezcla dos intenciones incompatibles

```sql
LotesRechazados.idRemito          -> remitos              NOT NULL   -- rechazo en RECEPCION
validacionesReIngreso.IdIngresoDevolucion -> IngresosDevoluciones NOT NULL -- viene de DEVOLUCION
```

`LotesRechazados` describe un lote rechazado **al recibirlo del proveedor**. Pero la validacion para reingresarlo (`validacionesReIngreso`) exige **obligatoriamente** un `IngresoDevolucion`, o sea una devolucion de cliente.

**Consecuencia: si rechazas un lote en la recepcion, no podes validarlo ni reingresarlo**, porque el circuito pide una devolucion que no existe. Ademas `StockRechazados.idLoteRechazado` no tiene FK hacia `LotesRechazados`.

Hay que decidir si `IdIngresoDevolucion` deberia ser nullable (para admitir rechazos de recepcion) o si el rechazo en recepcion se maneja de otra forma.

### 2. Nombres que confunden dos flujos distintos

| Tabla | Es en realidad de... |
|---|---|
| `HistorialesDevoluciones` | devoluciones al **proveedor** (→ `SolicitudesDevoluciones`) |
| `HistorialesDevolucionesVentas` | devoluciones del **cliente** (→ `Gestiones`) |
| `MotivosDevoluciones` | cliente — **pero no la referencia nadie** |
| `MotivosRemitosDevoluciones` | proveedor (→ usada por `DetallesDevoluciones`) |

`DevolucionesSolicitadas.idMotivoDevolucion` deberia apuntar a `MotivosDevoluciones` y no tiene FK.

### 3. Nota legal sobre el anexo E

Aunque el esquema permita sacar las notas de credito, **una devolucion de una venta facturada requiere emitir una nota de credito**. Si se instala A (devoluciones de cliente) conviene exigir tambien E, aunque no haya un FK que lo obligue.

### 4. `EstadosGestiones` no tiene PK

Es la tabla compartida por los 5 anexos con historial. Sin PK no se puede referenciar de forma confiable ni dibujar bien en un DER.

---

## Decisiones tomadas (2026-08-10)

| # | Decision |
|---|---|
| 1 | **Corte aprobado** (provisorio): flujo lineal / anexos / otros modulos. |
| 2 | `EstadosGestiones` → **queda en el nucleo** como catalogo. |
| 3 | **Aplicado**: `validacionesReIngreso.IdIngresoDevolucion` pasa a `NULL` para admitir rechazos de recepcion. |
| 4 | **Aplicado**: renombradas las 4 tablas que confundian cliente con proveedor. |
| 5 | Factura de compra: en revision (ver abajo). |

### Renombres aplicados

| Antes | Ahora | Lado |
|---|---|---|
| `HistorialesDevolucionesVentas` | `HistorialesDevolucionesCliente` | cliente |
| `HistorialesDevoluciones` | `HistorialesDevolucionesProveedor` | proveedor |
| `MotivosDevoluciones` | `MotivosDevolucionesCliente` | cliente |
| `MotivosRemitosDevoluciones` | `MotivosDevolucionesProveedor` | proveedor |

`dotnet build` → 0 errores. Sin rastros de los nombres viejos.

### Corte vigente

| Bloque | Tablas |
|---|---|
| Flujo lineal (nucleo) | **119** |
| Anexos (gestiones inversas) | 35 |
| Otros modulos | 18 |

Dependencias: `A_DevolucionCliente` y `D_Reembolsos` requieren `E_NotasCredDeb`. El resto solo el nucleo.

---

## CORRECCION IMPORTANTE del analisis previo

**El indice `indice_base_datos.json` tenia un bug de parseo: no reconocia constraints declaradas sin `CONSTRAINT [nombre]`.** Efectos:

- Se reporto **"32 tablas sin PRIMARY KEY"**. Es **falso**: las 32 tienen PK declarada sin nombre. **Hay 0 tablas sin PK.**
- Se reportaron 31 columnas `idXxx` sin FK. **10 de ellas si tenian FK**, entre otras `StockRechazados.idLoteRechazado`, `DevolucionesRealizadas.idDevolucion` y `.idNotaCredito`, `notasCredito.idMotivoNota`.
- El total de FKs no era 266 sino **276**.

El indice fue regenerado con un parser corregido. **Queda sin efecto la advertencia de que "las tablas sin PK rompen la generacion de DERs": no hay tablas sin PK.**

---

## Punto 5 · La factura de compra

### Que hay hoy

El circuito de compra es `OrdenesDeCompra` → `remitos` → stock. **`remitos` esta haciendo de remito y de comprobante fiscal a la vez**:

```sql
[ptoEmision]       INT            -- numeracion de comprobante
[nroRemito]        INT
[idClaseRemito]    INT            -- en sp_IngresarRemitosDesdeOCs: "1 = A" (clase de FACTURA)
[idCondicionIVA]   INT            -- condicion frente al IVA
[fechaVencimiento] DATETIME       -- vencimiento de pago (emision + 30 dias por defecto)
[leyenda]          VARCHAR (400)
```

El SP `sp_IngresarRemitosDesdeOCs` confirma la intencion: usa clase "A", condicion IVA "Responsable Inscripto" y calcula vencimiento a 30 dias. Eso es una factura, no un remito.

### El hueco real

Comparando ambos lados del negocio:

| | Venta | Compra |
|---|---|---|
| Documento | `Facturas` | `remitos` |
| Importe por renglon | `DetallesFacturas.montoPago` | **NO EXISTE** |
| Divisa | `DetallesFacturas.idDivisa` | **NO EXISTE** |
| IVA discriminado | `DetallesFacturasImpuestos.alicuota` | **NO EXISTE** |

**El circuito de compra registra cantidades pero nunca cuanto se pago.** `detallesRemito` solo tiene `cantidad`. El unico monto cercano es `CondicionesComerciales.montoPago`, que es la condicion de pago pactada por renglon de OC, no lo efectivamente facturado.

Consecuencias:
1. No se puede calcular el **credito fiscal de IVA** de las compras.
2. No se puede detectar una diferencia entre lo pedido, lo recibido y lo facturado.
3. No hay cuenta corriente con el proveedor ni seguimiento de pagos.

### Opciones a evaluar

**Opcion A — Separar factura de compra del remito.** Crear `FacturasCompra` (+ detalles + impuestos) espejo del lado venta, y dejar `remitos` como documento de entrega fisica. Es lo correcto conceptualmente: un proveedor puede facturar varios remitos juntos, y la relacion no siempre es 1 a 1.

**Opcion B — Asumir que `remitos` es el comprobante de compra.** Agregarle los campos que faltan (importes por renglon en `detallesRemito`, impuestos, divisa) y renombrar los campos para que digan lo que son. Mas simple, pero fuerza la relacion 1 remito = 1 factura.

**Opcion C — Dejarlo fuera del alcance.** Si la contabilidad y el IVA se llevan en un sistema aparte, documentarlo explicitamente para que no se lea como un olvido.

Pendiente de decidir.
