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
- **Módulo más acoplado hacia afuera**: `08_Devoluciones_Cancelaciones_Reembolsos` (27 FKs salientes, sobre todo hacia Pedidos/Gestión).
- **Módulos más autónomos** (buenos candidatos a base común): `02_Catálogo_Productos` (0 FKs salientes) y `01_Core_Entidades` (1 FK saliente).

## Los 11 módulos propuestos (ver detalle completo en INDICE_BASE_DATOS.md)

| # | Módulo | Tablas |
|---|---|---|
| 01 | Core / Entidades | 32 |
| 02 | Catálogo de Productos | 31 |
| 03 | Precios / Descuentos | 13 |
| 04 | Ventas / Facturación | 20 |
| 05 | Compras / Proveedores | 7 |
| 06 | Stock / Inventario | 10 |
| 07 | Logística / Envíos | 13 |
| 08 | Devoluciones / Cancelaciones / Reembolsos | 21 |
| 09 | Pedidos / Gestión | 12 |
| 10 | Obra Social / Afiliados | 9 |
| 11 | Reportes | 4 |

Esta clasificación es una **propuesta inicial** (heurística por nomenclatura + relaciones FK), no una decisión cerrada — está pendiente de discutir con el usuario.

## Pendiente / próximos pasos

- [ ] Decidir si se ajusta la agrupación en 11 módulos (por ejemplo, revisar si `08_Devoluciones...` conviene fusionar con Ventas/Facturación por su alto acoplamiento).
- [ ] Armar un DER por módulo (en vez de uno solo con las 172 tablas).
- [ ] Inicializar git en esta carpeta (`FarmaciaV2_5_Project/`) y hacer el primer commit — **todavía no se hizo** `git init` ni push a GitHub.
- [ ] Confirmar nombre y visibilidad del repo en GitHub antes de crear el remoto.

## Notas de estilo / preferencias del usuario

- Prefiere respuestas y archivos en español.
- Le gusta que se verifique el contenido real de los archivos antes de asegurar cosas (ya hubo un caso donde se afirmó erróneamente que el script no tenía datos, y sí tenía — desde entonces, verificar con grep/lectura real antes de dar certezas sobre contenido de archivos grandes).
