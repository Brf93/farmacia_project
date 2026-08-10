# Plan de trabajo — FarmaciaV2_5

> Estado al 2026-08-10. Rama `fix/integridad-y-modularizacion`, commit `9b7db2b`.
> Todo lo de integridad referencial ya está corregido y compilando. Esto es lo que falta.

## Regla de trabajo

Cada paso termina con una **verificación empírica contra el SQL Server**, no con "debería andar". Hay un contenedor `sqlserver` (SQL Server 2022, puerto 1433) con la base desplegada. Para pruebas usar `tempdb`, nunca `FarmaciaV2_5`.

---

## Fase 0 — Desplegar lo ya corregido

**Por qué primero:** la base desplegada todavía tiene el CHECK de vigencia roto, el `IDENTITY` en `ProductosFrio` y la PK vieja de `ProductoAtributo`. Sin esto, nada de lo que sigue se puede probar de verdad.

### 0.1 Instalar sqlpackage
No está instalado. Es lo que publica el `.dacpac` contra la base.
```
dotnet tool install -g microsoft.sqlpackage
```

### 0.2 Resolver el bloqueo de `ListaPreciosProveedor.idEntidadProveedor`
La columna es `NOT NULL` y la tabla tiene **21 filas**, así que el publish va a fallar.

El backfill automático **es imposible**: las listas 10, 11, 12, 15, 16 y 17 fueron usadas en órdenes de compra de 2 o 3 proveedores distintos (la 10 por 2216, 2224 y 2230), y otras 13 nunca se usaron. No hay forma de deducir el dueño.

Dos caminos:

- **(a) Script de pre-deploy** que agregue la columna como `NULL`, asigne un proveedor por defecto a las 21 listas y recién ahí la deje `NOT NULL`. Conserva el resto de los datos.
- **(b) Recrear la base** desde el dacpac. **Ojo:** se pierden 2381 ciudades, 214 principios activos, 37 países y 37 formas galénicas, que son datos de referencia cargados a mano. Habría que exportarlos antes.

**Recomendado: (a).** Menos pérdida y el dato asignado es tan arbitrario como los datos de prueba que ya hay.

### 0.3 Publicar y verificar
Las tres tablas que cambian estructura (`ProductoAtributo` PK, `ProductosFrio` IDENTITY, alícuotas a `DECIMAL(4,2)`) implican rebuild. Las tres primeras están vacías; la de alícuotas tiene 42 filas todas en 21.00, dentro del rango nuevo.

**Verificar después de publicar:**
```sql
-- el CHECK de vigencia ya no es siempre falso
SELECT definition FROM sys.check_constraints WHERE name='ck_HistPedVigencia';
-- ProductosFrio ya no es IDENTITY
SELECT is_identity FROM sys.columns WHERE object_id=OBJECT_ID('dbo.ProductosFrio') AND name='idProductoBase';
-- ProductoAtributo con PK compuesta
SELECT COUNT(*) FROM sys.index_columns ic JOIN sys.indexes i ON i.object_id=ic.object_id AND i.index_id=ic.index_id
WHERE i.is_primary_key=1 AND ic.object_id=OBJECT_ID('dbo.ProductoAtributo');  -- debe dar 2
```

---

## Fase 1 — La alícuota real en facturación

**Es el único bug que hoy produce datos incorrectos en producción.** Todo se factura al 21%, incluidos los medicamentos (10.5%) y los exentos (0%). Las 42 filas de `DetallesFacturasImpuestos` tienen 21.00 sin excepción.

### 1.1 Definir de dónde sale la alícuota
Ya está decidido: **se carga a mano**. Falta definir el punto de entrada concreto para una venta — el SP hoy no recibe ninguna alícuota como parámetro.

Opciones a evaluar:
- Parámetro por renglón en el TVP del pedido (`TVP_DetallePedido` no tiene alícuota).
- Tomarla de `HistorialesPrecios` para el SKU y la fecha (requiere la Fase 2 hecha).

### 1.2 Sacar el 21 hardcodeado
`sp_FacturarYVender_PedidoPagado`, línea ~194:
```sql
SELECT df.idDetalleFactura, @idTipoImpuestoIVA21, CAST(21.00 AS decimal(5,2))
```

### 1.3 Sacar la creación de catálogo del SP de facturación
El mismo SP hace `INSERT INTO dbo.TiposDeImpuestos(tipo) VALUES ('IVA')` si no lo encuentra, y lo busca con `WHERE tipo LIKE '%IVA%'` + `TOP(1)`. Un procedimiento de venta no debería dar de alta catálogos, y el `LIKE` matchearía cualquier tipo que contenga "IVA".

**Verificar:** facturar un medicamento al 10.5% y uno exento al 0%, y confirmar que `DetallesFacturasImpuestos` guarda esos valores y no 21.

---

## Fase 2 — Poblar `HistorialesPrecios`

La tabla existe, ahora acepta inserts (Fase 0), pero **ningún objeto la escribe** — verificado con `sys.sql_modules`: cero coincidencias.

### 2.1 Agregar `alicuota` a `TVP_DetalleListaProv`
Hoy tiene solo `idProductoSKU` y `precioCostoProvNeto`. Sin alícuota no se puede completar `HistorialesPrecios.alicuota`, que es `NOT NULL`.

### 2.2 Escribir en `HistorialesPrecios` desde los SPs de alta de lista
En `sp_AltaListaPrecioProveedor` (`idOrigenTipo` = 1, *Lista proveedor*) y en `sp_AltaListaPrecioPublico` (`idOrigenTipo` = 4, *Lista venta público*).

Campos que hay que resolver: `idMotivo` (existe "Cambio de política de precios" = 3), `idTipoImpuesto` (IVA = 1), `IdDivisa`.

**Verificar:** dar de alta una lista y confirmar que aparecen las filas correspondientes en `HistorialesPrecios` con la vigencia correcta.

---

## Fase 3 — Huecos funcionales restantes

### 3.1 `SP_AltaMedicamentoCompleto` nunca carga `ProductosFrio`
Recibe `@requiereFrio` y lo guarda en `ProductosMedicamentos`, pero **nunca inserta el rango de temperatura**. Hoy se puede marcar una vacuna como "requiere frío" sin decir entre qué temperaturas conservarla.

Faltan parámetros de temperatura mínima, máxima y escala.

**Verificar:** alta de un medicamento con `@requiereFrio = 1` y confirmar la fila en `ProductosFrio`.

### 3.2 Decidir qué pasa con `DetallesVentasImpuestos`
Tiene **0 filas** y ningún SP la escribe. Duplica a `DetallesFacturasImpuestos`. O se llena en el flujo de venta, o se elimina.

### 3.3 Actualizar las llamadas a `sp_AltaListaPrecioProveedor`
Cambió la firma: `@idEntidadProveedor` va **después de `@nombreLista`**. Cualquier llamada por posición se rompe.

---

## Fase 4 — Decisión de modelo: la factura de compra

Sigue abierto. El circuito de compra registra **cantidades pero nunca importes**: `detallesRemito` tiene solo `cantidad`, sin precio, divisa ni IVA discriminado.

Consecuencias: no se puede calcular crédito fiscal de IVA, ni detectar diferencias entre lo pedido / recibido / facturado, ni llevar cuenta corriente con el proveedor.

Contexto ya verificado:
- `remitos` **ya está haciendo de factura**: tiene `ptoEmision`, `nroRemito`, `idCondicionIVA`, `fechaVencimiento` y `leyenda`; y `sp_IngresarRemitosDesdeOCs` usa clase "A" con vencimiento a 30 días.
- El precio **sí está ligado** al producto vía `DetallesOc.idDetalleListaProveedor` → `detallesListaProveedor.precioCostoProvNeto`.
- La búsqueda temporal por `(SKU, fecha)` ahora es viable gracias a `idEntidadProveedor` + la validación de solapamientos, pero **hay que probarla con datos coherentes** (los actuales daban 0 o 21 precios, nunca 1).

Opciones:
- **A** — Crear `FacturasCompra` separada del remito. Refleja que un proveedor puede facturar varios remitos juntos.
- **B** — Asumir que `remitos` es el comprobante y completarlo. Más simple, fuerza 1 remito = 1 factura.
- **C** — Dejarlo fuera de alcance si la contabilidad va por otro sistema, documentándolo.

---

## Fase 5 — Cerrar la modularización

### 5.1 Confirmar el corte
Hay dos propuestas sobre la mesa:
- **Rev. 4** (`MODULARIZACION_PROPUESTA.md`): núcleo 154 / 18 fuera en 4 módulos.
- **Anexos** (`ANEXOS_GESTIONES_INVERSAS.md`): separar además las gestiones inversas → 119 lineal / 35 anexos / 18 otros.

Pendiente puntual: `Autorizaciones` queda fuera, ¿o se quiere aprobación obligatoria dentro del flujo?

### 5.2 Elegir la mecánica de separación
- Carpetas dentro del mismo proyecto (más simple, sin aislamiento real).
- Varios `.sqlproj` con referencias entre proyectos.
- Esquemas SQL distintos (`core`, `envios`, …) en vez de todo en `dbo`.

Con solo 4 módulos y 18 tablas afuera, quizá no valga la pena dividir en proyectos.

---

## Fase 6 — Los DER por módulo

Es el objetivo original de todo esto.

**Ya no hay obstáculo técnico:** se verificó que las 172 tablas tienen PK y que hay 279 FKs declaradas, así que las relaciones se dibujan bien. (La advertencia previa sobre "32 tablas sin PK" era un error de análisis, ya corregido.)

Un DER por módulo en vez de uno con 172 tablas. El JSON `indice_base_datos.json` tiene los datos para generarlos automáticamente.

---

## Orden sugerido

```
Fase 0  desplegar          <- desbloquea probar todo lo demas
Fase 1  alicuota real      <- unico bug que genera datos incorrectos hoy
Fase 2  HistorialesPrecios <- depende de la 0
Fase 3  huecos funcionales
Fase 4  decision factura de compra   (independiente, se puede adelantar)
Fase 5  cerrar modularizacion        (independiente)
Fase 6  DERs                         <- objetivo final
```

Las fases 4 y 5 son decisiones de diseño y no dependen de las anteriores: se pueden discutir en paralelo.
