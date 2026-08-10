# Proyecto: FarmaciaV2_5 — Base de datos SQL Server

## Contexto general

Base de datos de un sistema de farmacia (SQL Server), diseñada y desarrollada por el usuario (Franco). El proyecto **no tiene front ni back end** — por ahora es solo la base de datos, con el objetivo de versionarla en GitHub y, más adelante, modularizarla porque creció mucho (172 tablas) y ya no es manejable como un solo DER.

Entorno de trabajo: macOS, VS Code con las extensiones **mssql** y **SQL Database Projects**.

## Qué se hizo hasta ahora

1. **Origen**: el usuario tenía un script `.txt` generado con SSMS ("Generate Scripts") con el nombre `FarmaciaDBV3.0.1.txt`, ubicado en `../FarmaciaDBV3.0.1.txt` (un nivel arriba de esta carpeta). Ese script mezclaba schema completo + stored procedures + **datos de prueba** (confirmado por el usuario que son datos inventados para testing, no reales — nombres, emails y teléfonos con patrones secuenciales tipo `contacto1006@correo.com`).
2. **Extracción de schema-only**: usando la extensión **SQL Database Projects** de VS Code (`Create Project from Database`, opción de organización **Schema/Object Type**), se generó este proyecto (`FarmaciaV2_5_Project/`) con la estructura pura (sin datos), un archivo `.sql` por objeto:
   - `dbo/Tables/` → 172 archivos, uno por tabla
   - `dbo/StoredProcedures/` → 25 archivos
   - `dbo/UserDefinedTypes/` → 5 archivos (Table-Valued Parameters)
3. **Análisis e indexado**: se parsearon las 172 tablas (columnas, PKs, FKs, constraints) y se generaron dos archivos en esta misma carpeta:
   - **`INDICE_BASE_DATOS.md`** — índice legible: resumen por módulo, matriz de dependencias cruzadas entre módulos, tablas más referenciadas (hubs), y detalle completo de cada tabla (columnas, PK, FKs) agrupado por módulo propuesto.
   - **`indice_base_datos.json`** — mismo dato en formato máquina (incluye el campo `module` por tabla), útil para generar diagramas o scripts a futuro.

## Números clave

- 172 tablas, 709 columnas, 267 foreign keys.
- **Hubs del modelo** (tablas más referenciadas, cuidado al dividir): `Entidades` (40 referencias — padre polimórfico de Clientes/Empleados/Médicos/Proveedores/Sucursales) y `ProductosSKU` (20 referencias).
- **Segundo hub detectado** (2026-08-10): `Gestiones` (módulo 09) actúa como supertipo polimórfico de `Pedidos`/`Ventas`/`Cancelaciones`/`DevolucionesSolicitadas`/`ReembolsosSolicitados`/`Envios` (cada uno tiene FK 1:1 hacia `Gestiones`), igual que `Entidades` lo es de personas/sucursales. Explica por qué `08_Devoluciones...` está más acoplado a `09_Pedidos_Gestion` (10 FKs) que a Ventas (3 FKs). Pendiente de decidir si se separa un "núcleo de gestión" (`Gestiones`/`GestionesTipo`/`EstadosGestiones`) del resto de `09`.
- **Módulo más acoplado hacia afuera**: `08_Devoluciones_Cancelaciones_Reembolsos` (26 FKs salientes, sobre todo hacia Pedidos/Gestión).
- **Módulos más autónomos** (buenos candidatos a base común): `02_Catálogo_Productos` (0 FKs salientes) y `01_Core_Entidades` (1 FK saliente).

## Los 11 módulos propuestos (ver detalle completo en INDICE_BASE_DATOS.md)

| # | Módulo | Tablas |
|---|---|---|
| 01 | Core / Entidades | 32 |
| 02 | Catálogo de Productos | 31 |
| 03 | Precios / Descuentos | 12 |
| 04 | Ventas / Facturación | 20 |
| 05 | Compras / Recepción | 14 |
| 06 | Stock / Inventario | 10 |
| 07 | Logística / Envíos | 6 |
| 08 | Devoluciones / Cancelaciones / Reembolsos | 22 |
| 09 | Pedidos / Gestión | 12 |
| 10 | Obra Social / Afiliados | 9 |
| 11 | Reportes | 4 |

Esta clasificación es una **propuesta inicial** (heurística por nomenclatura + relaciones FK) que ya recibió un primer ajuste manual (2026-08-10, ver abajo) — sigue sin ser una decisión cerrada.

**Ajustes aplicados el 2026-08-10** (revisión módulo por módulo junto con el usuario):
- `CondicionesComerciales` pasó de `03_Precios_Descuentos` a `05_Compras_Proveedores` — solo la usa `DetallesOc` (compras), no tenía nada que ver con Precios.
- El módulo `05_Compras_Proveedores` se renombró a `05_Compras_Recepcion` y absorbió el cluster de "remitos de proveedor" que antes estaba en `07_Logistica_Envios` (`remitos`, `detallesRemito`, `RemitosCopias`, `ClasesRemitos`, `CopiasRemitos`, `TiposRemitos`) — esas tablas tienen FKs hacia `OrdenesDeCompra`/`Entidades` (proveedor), son recepción de mercadería, no envíos a cliente.
- `07_Logistica_Envios` quedó reducido a las tablas de despacho real al cliente (`Envios`, `DetallesEnvios`, `EstadosEnvios`, `HistorialesEnvios`, `LogisticaEmpresas`, `MotivosEnvios`).
- `MotivosRemitosDevoluciones` pasó de `07_Logistica_Envios` a `08_Devoluciones_Cancelaciones_Reembolsos` — solo la referencia `DetallesDevoluciones`, estaba mal ubicada.
- `HistorialesProveedor` se evaluó y se decidió dejarla en `05_Compras_Recepcion` (ya no cruza a `07`, porque `remitos` se mudó al mismo módulo).

## Segmentación — Revisión 4 (2026-08-10) — LA VIGENTE

Ver **`MODULARIZACION_PROPUESTA.md`** y el artifact: https://claude.ai/code/artifact/598a0ec7-399b-4866-9090-c227f936cd32

### Error de criterio corregido (importante para futuras sesiones)

Las revisiones 1 a 3 sacaron módulos del núcleo con criterio **técnico** ("nadie referencia esta tabla, se puede desacoplar"). **Ese criterio es incorrecto y produjo huecos en la operación.** El usuario lo señaló.

El criterio correcto, que había pedido desde el principio: **el núcleo debe cubrir el flujo completo del negocio —de la compra de insumos a la entrega al cliente— sin huecos.** Solo se excluyen los envíos (decisión explícita) y lo que no participa del flujo.

Módulos que se habían sacado mal y volvieron al núcleo:
- **Pedidos** — `SP_AltaPedidoConDetalles` → `sp_FacturarYVender_PedidoPagado` es el ÚNICO camino de venta; no existe SP de venta directa. `requiereEnvio` es solo un flag (BIT), no significa que Pedidos sea de envíos.
- **Compras / Recepción** — comprar insumos es el primer paso del flujo.
- **Cadena de frío** — `ProductosMedicamentos.requiereFrio` ya está en el núcleo; sin el módulo no se puede decir a qué temperatura.
- **Organizaciones** — es el laboratorio / titular de registro (regulatorio). NO es lo mismo que `Marcas`: `Marcas` es solo un nombre, `Organizaciones` es la empresa jurídica y `RolesOrgProductos` dice si es fabricante/importador/titular.
- **Agenda** — `AgendasEntidades.idEntidad` apunta a `Entidades` genérico: es la libreta de contactos de TODA entidad, no de envíos (los envíos tienen `EntidadesDestinatarios` aparte).
- **Devoluciones (parte)** — el bloque mezcla dos flujos: `Cancelaciones`/`DetallesCancelaciones` (→ `HistorialesOrdenesCom`) y `SolicitudesDevoluciones` (→ `remitos`) son del lado **proveedor**, o sea compras. Solo `DevolucionesSolicitadas`/`ReembolsosSolicitados` (→ `Ventas`) son del lado cliente.

### Corte vigente

**Núcleo: 154 tablas. Fuera: 18 en 4 módulos.** Validado por script: el núcleo no tiene ninguna FK hacia los 4 módulos, y cada módulo depende solo del núcleo. Cobertura del flujo verificada en 20 pasos: **0 huecos**.

Fuera del núcleo:
- **Envíos / Logística (7)** — excluido por decisión explícita del usuario.
- **Atributos EAV (5)** — ningún SP lo toca; además está roto.
- **Reportes (4)** — capa analítica sobre el flujo.
- **Autorizaciones (2)** — aprueba excepciones sobre `Gestiones`; una venta normal no lo atraviesa. **Pendiente confirmar con el usuario.**

## Cambios de esquema APLICADOS (2026-08-10)

| Archivo | Cambio |
|---|---|
| `dbo/Tables/Ventas.sql` | `idGestion` → `NULL` y FK repuntado de `Pedidos.idPedido` a `Gestiones.idGestion` (constraint `FK_Ventas_Gestiones`) |
| `dbo/Tables/Lotes.sql` | `idRemito` → `NULL` (el FK sigue inline: Compras es núcleo) |
| `dbo/Tables/DetallesVentasOOSS.sql` | Eliminado el FK duplicado hacia `ListaPreciosDescuento` |
| `dbo/StoredProcedures/SP_Carga_LoteProducto.sql` | `@idRemito int` → `@idRemito int = NULL` |

**Revertido:** el patrón de constraints externalizadas (`dbo/Modulos/`) se eliminó — con Compras en el núcleo, `Lotes.idRemito → remitos` ya no cruza ningún límite de módulo.

**Por qué el cambio en `Ventas` no rompe datos:** `Pedidos.idPedido` no es IDENTITY, es FK a `Gestiones.idGestion` (subtipo con PK compartida). Todo `idPedido` ya era un `idGestion` válido.

`dotnet build` → Compilación correcta, 0 advertencias, 0 errores. `bin/` y `obj/` agregados al `.gitignore`. Total FKs: 267 → 266. **Nada commiteado todavía.**

## Problemas estructurales pendientes

1. **`ProductosFrio.idProductoBase` es `IDENTITY(1,1)` Y FK a `ProductosBase`** — contradictorio, no se puede insertar el id de un producto real sin `SET IDENTITY_INSERT`.
2. **`SP_AltaMedicamentoCompleto` nunca inserta en `ProductosFrio`** — recibe `@requiereFrio` y lo guarda, pero el rango de temperatura no se carga nunca.
3. **`ProductoAtributo`**: PK solo en `idProductoSKU` (un atributo por SKU); `idOpcion NOT NULL` obliga opción de lista aun en texto/número libre; `idProductoSKU` sin FK.
4. **32 tablas sin PK** — rompe la generación de DERs. En el núcleo: `ProductosMedicamentos`, `ProductosNoMedicamentos`, `MedicamentosPrincActivo`, `EstadosGestiones`, `Envios`, `NotasComerciales`, `notasCredito`, `notasDebito`.
5. **31 columnas `idXxx` sin FK declarada.**
6. **Nombres confusos**: `MotivosDevoluciones` (cliente) vs `MotivosRemitosDevoluciones` (proveedor) — conviene **renombrar, no unificar**: son conceptos distintos.

## Precios: correcciones aplicadas y verificadas contra SQL Server (2026-08-10)

Hay un **SQL Server 2022 en Docker** (contenedor `sqlserver`, puerto 1433) con la base `FarmaciaV2_5` desplegada y datos de prueba. Se puede verificar empíricamente en vez de razonar sobre los `.sql`. La password SA está en el env del contenedor. **Usar `tempdb` para pruebas, no tocar `FarmaciaV2_5`.**

### Bugs encontrados y corregidos en `HistorialesPrecios`

| Antes | Ahora | Cómo se verificó |
|---|---|---|
| `CHECK ([vigenciaDesde]<[vigenciaDesde])` | `CHECK ([vigenciaDesde]<[vigenciaHasta])` | Siempre falso → **ningún INSERT era posible**. Probado en tempdb: rechazaba rango válido e invertido. La tabla tiene 0 filas en la base real. |
| `CHECK ([alicuota]>=(1) AND <=(100))` | `CHECK ([alicuota]>=(0) AND <(100))` | Ver "alícuota unificada" abajo. |

### Alícuota: tipo y CHECK unificados en las 3 tablas

`DECIMAL` es el tipo correcto (nunca `FLOAT`/`REAL`: son binarios y no representan exacto 10.5 o 21.3, lo que en cálculo fiscal produce diferencias de centavos).

Estaban desalineadas entre sí:

| Tabla | Antes | Ahora |
|---|---|---|
| `HistorialesPrecios.alicuota` | `DECIMAL(4,2)` + `>=1 AND <=100` | `DECIMAL(4,2)` + `>=0 AND <100` |
| `DetallesFacturasImpuestos.alicuota` | `DECIMAL(5,2)` + `>=0 AND <=100` | `DECIMAL(4,2)` + `>=0 AND <100` |
| `DetallesVentasImpuestos.alicuota` | `DECIMAL(5,2)` + `>=1 AND <=100` | `DECIMAL(4,2)` + `>=0 AND <100` |

Criterio: `DECIMAL(4,2)` almacena exactamente 0.00–99.99, que cubre toda alícuota real (IVA 0 / 10.5 / 21 / 27, IIBB, internos). El `<100` hace que **el CHECK y el tipo declaren el mismo dominio**: antes con `<=100` el valor 100 pasaba el CHECK pero el tipo no podía guardarlo.

Nota honesta: el error para el valor 100 **sigue siendo "arithmetic overflow"**, porque la conversión al tipo ocurre antes de evaluar el CHECK. La mejora es de coherencia interna del esquema, no del mensaje de error.

Estrechar (5,2)→(4,2) es seguro: el máximo en la base es 21.00.

Probado en tempdb: 0 / 2.5 / 5 / 10.5 / 21 / 27 / 99.99 aceptadas; 100 y -1 rechazadas.

### Cómo se carga la alícuota (definido por Franco)

**Se ingresa a mano al cargar los datos.** Si un producto tiene otra alícuota, se carga otro registro. **No hace falta tabla de tasas ni categoría fiscal en el producto por ahora.**

El `21.00` hardcodeado en `sp_FacturarYVender_PedidoPagado` (línea ~194) fue **una solución de apuro de Franco, no definitiva** — queda pendiente reemplazarlo para que tome la alícuota real en vez del literal.

**`HistorialesPrecios` no la escribe nadie**: verificado con `sys.sql_modules` sobre la base desplegada, cero objetos la mencionan. La base tiene **cero triggers** y los 25 SPs desplegados son los mismos del proyecto.

### `ListaPreciosProveedor` — se agregó `idEntidadProveedor`

Sin ese vínculo, buscar el precio de costo por `(idProductoSKU, fecha)` era **ambiguo por diseño**. Medido sobre los datos reales al 2026-01-15: 14 SKUs con **0** precios aplicables, 6 SKUs con **21**, y **ninguno con exactamente 1**. El SKU 7 tenía 21 listas vigentes a la vez (1250, 1260, 1270...).

Se agregó la columna `NOT NULL` + FK a `Entidades` + índice `IX_ListaPreciosProveedor_Prov_Vigencia`.

### `sp_AltaListaPrecioProveedor` — nuevo parámetro y validaciones

- Nuevo parámetro `@idEntidadProveedor` (va después de `@nombreLista`) — **rompe llamadas existentes por posición**.
- Valida que la entidad exista y sea proveedor (`ProveedoresEmpresas` o `ProveedoresPersonas`) → errores 51015 / 51016.
- **Impide vigencias solapadas** para el mismo proveedor+SKU → error 51017. Solo considera listas con `estado = 1`.
- Probado en tempdb: detecta solape del mismo proveedor, no bloquea sin solape, y **no bloquea a otro proveedor**.

### OJO al desplegar

`ListaPreciosProveedor` tiene **21 filas** en la base y la columna nueva es `NOT NULL` → **el deploy va a fallar sin backfill**. Y el backfill **es imposible con los datos actuales**: las listas 10, 11, 12, 15, 16, 17 fueron usadas en OCs de 2 o 3 proveedores distintos (ej. lista 10 → proveedores 2216, 2224, 2230), y otras 13 listas nunca se usaron. Como son datos de prueba inventados, lo razonable es **recrear la base desde el dacpac**.

## Integridad referencial: correcciones aplicadas (2026-08-10)

Después de corregir el parser del índice, se auditaron las afirmaciones previas contra `sys.foreign_keys` de la base desplegada. **Tres eran falsas** (todas por el bug del parser):

| Se había afirmado | Realidad |
|---|---|
| `MotivosDevoluciones` no la referencia nadie | tiene 1 referencia (`DevolucionesSolicitadas.idMotivoDevolucion`) |
| `DevolucionesRealizadas.idNotaCredito` sin FK | tiene FK a `NotasComerciales` |
| `StockRechazados.idLoteRechazado` sin FK | tiene FK a `LotesRechazados` |

Y el número **"31 columnas `idXxx` sin FK" era muy erróneo**: las reales eran **2**. Las otras 23 son PKs de catálogos sin `IDENTITY` — hay que asignarles el ID a mano, que es una decisión de diseño, no un error.

### Los 2 FKs faltantes reales + el IDENTITY — corregidos

| Tabla | Cambio | Verificación previa |
|---|---|---|
| `TiposDeEnvases` | + FK `idMaterialEnvase` → `TiposMaterialEnvase` | 15 filas, 0 huérfanos, columna NOT NULL |
| `ProductoAtributo` | + FK `idProductoSKU` → `ProductosSKU` | tabla vacía, sin referencias entrantes |
| `ProductoAtributo` | PK `(idProductoSKU)` → **`(idProductoSKU, idAtributo)`** | antes cada SKU admitía **un solo atributo** |
| `ProductoAtributo` | `idOpcion` → `NULL` | con NOT NULL había que inventar una opción de lista para atributos de texto/número/fecha libres |
| `ProductosFrio` | `idProductoBase` deja de ser `IDENTITY` | tabla vacía; es PK+FK a `ProductosBase` (subtipo con PK compartida), el IDENTITY lo hacía ininsertable |

Probado en tempdb: varios atributos por SKU OK, atributo duplicado rechazado, SKU inexistente rechazado, e insertar un id de producto existente en `ProductosFrio` ya funciona sin `SET IDENTITY_INSERT`.

**Estado del índice:** 279 FKs, 0 tablas sin PK, 0 columnas `idXxx` sin FK ni PK.

## Pendiente / próximos pasos

- [ ] Reemplazar el `21.00` hardcodeado de `sp_FacturarYVender_PedidoPagado` por la alícuota real (Franco lo puso para salir del paso).
- [ ] Agregar `alicuota` a `TVP_DetalleListaProv` + al SP de alta de lista, para poder poblar `HistorialesPrecios` (se carga a mano, por renglón).
- [ ] `DetallesVentasImpuestos` no la escribe ningún SP (0 filas) — definir si se llena o se elimina.
- [ ] Propagar los cambios a la base desplegada (hoy sigue con el CHECK roto).
- [ ] Confirmar el corte 154 / 18, en particular si `Autorizaciones` queda fuera o se quiere aprobación obligatoria en el flujo.
- [ ] Arreglar la cadena de frío: sacar el `IDENTITY` de `ProductosFrio` y completar `SP_AltaMedicamentoCompleto` para que cargue el rango de temperatura.
- [ ] Resolver las tablas sin PK del núcleo — **prerrequisito para que los DERs salgan bien dibujados**.
- [ ] Armar un DER por módulo (en vez de uno solo con las 172 tablas).
- [ ] Definir la mecánica de separación. Con solo 4 módulos y 18 tablas afuera quizá no haga falta dividir en varios `.sqlproj`: puede alcanzar con carpetas y un esquema SQL aparte.
- [ ] Commitear los cambios de esquema (el build pasa limpio, nada commiteado aún).
- [ ] Confirmar nombre y visibilidad del repo en GitHub antes de crear el remoto (el `git init` local y el primer commit ya están hechos).

## Notas de estilo / preferencias del usuario

- Prefiere respuestas y archivos en español.
- Le gusta que se verifique el contenido real de los archivos antes de asegurar cosas (ya hubo un caso donde se afirmó erróneamente que el script no tenía datos, y sí tenía — desde entonces, verificar con grep/lectura real antes de dar certezas sobre contenido de archivos grandes).
