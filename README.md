# Farmacia · TP de Bases de Datos I

Base de datos de una farmacia en SQL Server. Cubre el recorrido completo de un producto: se compra a un proveedor, se recibe con su remito, se controla, entra al stock por lote, se vende y se factura, con o sin obra social. También contempla las devoluciones, los reembolsos y las notas de crédito.

Es el trabajo práctico de **Bases de Datos I** de la Tecnicatura Universitaria en Programación (UTN FRC), del segundo semestre de 2025. Este repositorio tiene la estructura de la base, sin datos: el sistema que la usa, en una versión más chica, es el [TP de Programación II](https://github.com/Brf93/TPLogicaWebApi).

## En números

| | |
|---|---|
| Tablas | 172, en 11 módulos |
| Claves foráneas | 279 |
| Procedimientos almacenados | 25, todos con transacción |
| Tipos de tabla para recibir detalles | 5 |

## Qué cubre

| Módulo | Tablas | Qué guarda |
|---|---|---|
| Entidades | 32 | Clientes, empleados, médicos, proveedores y sucursales, con sus domicilios y contactos |
| Catálogo de productos | 31 | Medicamentos y otros productos, principios activos, formas galénicas, envases y códigos de barras |
| Precios y descuentos | 12 | Listas de precios al público y de proveedores, con su vigencia |
| Ventas y facturación | 20 | Ventas, facturas, impuestos y medios de pago |
| Compras y recepción | 14 | Órdenes de compra y remitos |
| Stock | 10 | Lotes, vencimientos, almacenes y movimientos |
| Logística y envíos | 6 | Envíos al cliente y su seguimiento |
| Devoluciones y reembolsos | 22 | Devoluciones de clientes y a proveedores, cancelaciones y notas de crédito y débito |
| Pedidos y gestiones | 12 | Pedidos y su historial de estados |
| Obras sociales | 9 | Afiliados, planes, recetas y coberturas |
| Reportes | 4 | Reportes de facturación y de afiliados |

El detalle de cada tabla, con sus columnas y relaciones, está en [`INDICE_BASE_DATOS.md`](INDICE_BASE_DATOS.md).

## Cómo está pensada

- **Una entidad para todos.** Clientes, empleados, médicos, proveedores y sucursales comparten la tabla `Entidades`. Así los domicilios y los contactos se resuelven una sola vez.
- **Lo mismo con las gestiones.** Pedidos, ventas, envíos y devoluciones parten de `Gestiones`, y cada una agrega lo suyo.
- **El producto y su presentación van por separado.** `ProductosBase` es el producto; `ProductosSKU`, cada presentación que se compra, se guarda y se vende.
- **El stock se lleva por lote,** con fecha de fabricación y de vencimiento.
- **Los estados tienen historial.** Pedidos, ventas, envíos, órdenes de compra y stock guardan cada cambio.

## Procedimientos principales

| Procedimiento | Qué hace |
|---|---|
| `SP_AltaMedicamentoCompleto` | Da de alta un medicamento con sus datos |
| `sp_AltaOCConDetalles` | Crea una orden de compra con sus renglones |
| `sp_IngresarRemitosDesdeOCs` | Ingresa los remitos de las órdenes de compra |
| `SP_Carga_LoteProducto` | Carga un lote al stock |
| `SP_AltaRecetaMedica` | Registra una receta médica |
| `SP_AltaPedidoConDetalles` | Crea un pedido con sus renglones |
| `sp_FacturarYVender_PedidoPagado` | Convierte un pedido pagado en venta y factura, con obra social o sin ella |

Cada uno valida los datos y trabaja dentro de una transacción: si algo falla, no se guarda nada.

## Estructura

```
dbo/
  Tables/              172 tablas, una por archivo
  StoredProcedures/    25 procedimientos
  UserDefinedTypes/    5 tipos de tabla
FarmaciaV2_5_Project.sqlproj   Proyecto de base de datos
INDICE_BASE_DATOS.md           Índice de tablas, columnas y relaciones
```

## Cómo correrlo

Necesitás el [SDK de .NET 8](https://dotnet.microsoft.com/download) y SQL Server 2022.

1. Compilá el proyecto. Genera el archivo `.dacpac` con toda la estructura:
   ```bash
   dotnet build
   ```
2. Instalá la herramienta que lo publica:
   ```bash
   dotnet tool install -g microsoft.sqlpackage
   ```
3. Publicalo en tu servidor. Crea la base `FarmaciaV2_5`:
   ```bash
   sqlpackage /Action:Publish /SourceFile:bin/Debug/FarmaciaV2_5_Project.dacpac \
     /TargetServerName:localhost /TargetDatabaseName:FarmaciaV2_5 \
     /TargetUser:sa /TargetPassword:<tu clave> /TargetTrustServerCertificate:True
   ```

## Historia

- **2025 · El diseño.** Las 172 tablas y los 25 procedimientos los pensamos y escribimos a mano, sin IA.
- **Agosto de 2026 · La revisión.** La pasé a un proyecto de base de datos, la subí a GitHub y usé Claude para revisarla e indexarla. De ahí salieron ajustes en 17 tablas y 2 procedimientos, que figuran en el historial con su coautoría. El primer commit guarda la versión original.

## Autores

Trabajo en partes iguales entre **Joaquín Zambrano** y **Franco** ([Brf93](https://github.com/Brf93)).
