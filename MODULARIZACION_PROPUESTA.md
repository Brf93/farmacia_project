# Segmentacion de FarmaciaV2_5 — Revision 4

> Analisis del 2026-08-10 sobre las 172 tablas de `dbo/Tables`.
>
> **Revision 4 corrige un error de criterio de las revisiones 1 a 3.**

## Que estaba mal antes

Las revisiones anteriores sacaron modulos del nucleo con un criterio **tecnico**: "esta tabla no la referencia nadie, entonces se puede desacoplar". Ese criterio es incorrecto. Que una tabla se pueda desacoplar sin romper el esquema no significa que la farmacia pueda **operar** sin ella.

El criterio correcto, que es el que se pidio desde el principio: **el nucleo tiene que cubrir el flujo completo del negocio, desde la compra de insumos hasta la entrega al cliente, sin huecos.** Solo se excluyen los envios (por decision explicita) y lo que no participa de ese flujo.

Errores concretos que se cometieron:

| Modulo | Se habia sacado porque... | Por que estaba mal |
|---|---|---|
| **Pedidos** | tras repuntar `Ventas`, nada lo referenciaba | `SP_AltaPedidoConDetalles` → `sp_FacturarYVender_PedidoPagado` es el **unico** camino de venta. No existe SP de venta directa. `requiereEnvio` es un flag, no la razon de ser de la tabla. |
| **Compras / Recepcion** | el FK a `remitos` se podia externalizar | Comprar insumos es literalmente el primer paso del flujo. |
| **Cadena de frio** | parecia un agregado | `ProductosMedicamentos.requiereFrio` ya vive en el nucleo. Sin el modulo, el nucleo dice "requiere frio" pero no puede decir a que temperatura. |
| **Organizaciones** | parecia opcional | Es el laboratorio / titular de registro del producto. Informacion regulatoria. |
| **Agenda** | parecia CRM accesorio | Es la libreta de contactos de **toda** entidad (mostrador, afiliados, proveedores), no de envios. |
| **Devoluciones** (parte) | se agrupo todo junto | El bloque mezcla dos flujos: cancelar una OC y devolver al proveedor son parte de **compras**; la devolucion del cliente es post-venta. |

## Resultado corregido

- **Nucleo: 154 tablas** — el flujo completo, sin huecos.
- **Fuera: 18 tablas** en 4 modulos.

Verificado por script: el nucleo **no tiene ni una FK** hacia ninguno de los 4 modulos, y cada modulo depende solo del nucleo.

## Cobertura del flujo (verificada, 0 huecos)

| Paso | Tablas en el nucleo |
|---|---|
| 1. Compra de insumos | 10 |
| 1b. Cancelar una OC | 5 |
| 2. Recepcion de mercaderia | 7 |
| 2b. Devolver al proveedor | 3 |
| 3. Control de calidad | 5 |
| 4. Alta de stock | 7 |
| 5. Catalogo del producto | 7 |
| 5b. Cadena de frio | 2 |
| 5c. Laboratorio / titular | 3 |
| 6. Precios y descuentos | 7 |
| 7. Contacto del cliente | 8 |
| 8. Pedido | 8 |
| 9. Venta | 5 |
| 10. Facturacion | 8 |
| 10b. Descuentos en factura | 2 |
| 11. Obra social | 12 |
| 12. Nota de credito / debito | 7 |
| 13. Devolucion del cliente | 6 |
| 13b. Reingreso al stock | 3 |
| 14. Reembolso | 6 |

Mas 33 tablas de catalogos de apoyo (unidades, tipos, paises, etc.).

## Los 4 modulos que quedan fuera

### Envios / Logistica (7)
`Envios`, `DetallesEnvios`, `EstadosEnvios`, `HistorialesEnvios`, `LogisticaEmpresas`, `MotivosEnvios`, `EntidadesDestinatarios`

Excluido por decision explicita. Una farmacia que entrega por mostrador no lo necesita. Tiene su propia tabla de destinatarios, separada de `Agenda`.

### Reportes (4)
`ReportesAfiliados`, `ReportesFacturacion`, `detallesReporteAfiliados`, `detallesReporteFacturacion`

Capa analitica **sobre** el flujo, no parte de el. Se puede resolver con vistas o BI externo.

### Atributos dinamicos EAV (5)
`Atributos`, `AtributosOpciones`, `TiposAtributos`, `CategoriasAtributo`, `ProductoAtributo`

Ningun stored procedure lo toca — `SP_AltaMedicamentoCompleto` no lo usa. Es flexibilidad de catalogo para no-medicamentos. Ademas esta roto (ver problemas).

### Autorizaciones (2)
`Autorizaciones`, `AutorizacionesPorGestiones`

Se engancha a `Gestiones` generico: aprueba **excepciones** dentro de cualquier proceso. Una venta normal no lo atraviesa. **Si se quiere aprobacion obligatoria en el flujo, hay que moverlo al nucleo.**

---

## Cambios de esquema aplicados

| Archivo | Cambio | Estado |
|---|---|---|
| `Ventas.sql` | `idGestion` → `NULL`, FK repuntado de `Pedidos.idPedido` a `Gestiones.idGestion` | vigente |
| `Lotes.sql` | `idRemito` → `NULL` (el FK vuelve a estar inline: Compras es nucleo) | vigente |
| `DetallesVentasOOSS.sql` | Eliminado el FK duplicado hacia `ListaPreciosDescuento` | vigente |
| `SP_Carga_LoteProducto.sql` | `@idRemito int` → `@idRemito int = NULL` | vigente |
| `dbo/Modulos/` | Patron de constraint externalizada | **revertido** — con Compras en el nucleo, el FK ya no cruza ningun limite |

`dotnet build` → Compilacion correcta, 0 advertencias, 0 errores.

---

## Problemas estructurales pendientes

### 1. `ProductosFrio.idProductoBase` es IDENTITY y FK a la vez

```sql
[idProductoBase] INT IDENTITY (1, 1) NOT NULL,
CONSTRAINT [FK__Productos__idPro__5A1A5A11] FOREIGN KEY ([idProductoBase]) REFERENCES [dbo].[ProductosBase]
```

Contradictorio: la columna autogenera su valor pero ademas tiene que coincidir con un `ProductosBase` existente. No se puede insertar el id de un producto real sin `SET IDENTITY_INSERT`. **Hay que sacarle el IDENTITY.**

### 2. La cadena de frio nunca se carga

`SP_AltaMedicamentoCompleto` recibe `@requiereFrio` y lo escribe en `ProductosMedicamentos`, pero **nunca inserta en `ProductosFrio`**. El rango de temperatura no se registra en ningun momento. Falta completar el SP.

### 3. `ProductoAtributo` — dos defectos

- PK solo en `idProductoSKU` → cada SKU admite **un solo atributo**. Deberia ser `(idProductoSKU, idAtributo)`.
- `idOpcion` es `NOT NULL` → obliga a elegir una opcion de lista aunque el atributo sea texto, numero o fecha libre.
- `idProductoSKU` no tiene FK hacia `ProductosSKU`.

### 4. 32 tablas sin PRIMARY KEY

Rompe la generacion de DERs. En el nucleo, las que mas importan: `ProductosMedicamentos`, `ProductosNoMedicamentos`, `MedicamentosPrincActivo`, `EstadosGestiones`, `Envios`, `NotasComerciales`, `notasCredito`, `notasDebito`.

### 5. 31 columnas `idXxx` sin FK declarada

Las mas graves: `ProductoAtributo.idProductoSKU`, `StockRechazados.idLoteRechazado`, `DevolucionesRealizadas.idDevolucion`, `DevolucionesRealizadas.idNotaCredito`, `notasCredito.idMotivoNota`.

### 6. Conceptos duplicados

`MotivosDevoluciones` vs `MotivosRemitosDevoluciones` (mismo nombre de columna `idMotivoDev`, uno para cliente y otro para proveedor: conviene renombrar en vez de unificar). `Motivos` generico conviviendo con 5 catalogos especificos.

---

## Para decidir

1. **Confirmar el corte 154 / 18.** En particular: `Autorizaciones` fuera, ¿o se quiere aprobacion obligatoria dentro del flujo?
2. **Arreglar el IDENTITY de `ProductosFrio`** y completar `SP_AltaMedicamentoCompleto` para que cargue el rango de temperatura.
3. **Resolver las tablas sin PK del nucleo** antes de generar los DERs.
4. **Definir la mecanica de separacion**: con solo 4 modulos y 18 tablas afuera, quiza no haga falta dividir en varios `.sqlproj` — puede alcanzar con carpetas y un esquema SQL aparte.
