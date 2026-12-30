# Índice de la base de datos

Generado a partir de `dbo/Tables`: 172 tablas, 709 columnas y 279 claves foráneas.

El asterisco marca las columnas que se numeran solas (`IDENTITY`).

## Resumen por módulo

| Módulo | Tablas | Relaciones internas | Relaciones con otros módulos |
|---|---|---|---|
| 01_Core_Entidades | 32 | 35 | 1 |
| 02_Catalogo_Productos | 31 | 33 | 0 |
| 03_Precios_Descuentos | 12 | 11 | 7 |
| 04_Ventas_Facturacion | 20 | 23 | 21 |
| 05_Compras_Recepcion | 14 | 12 | 12 |
| 06_Stock_Inventario | 10 | 9 | 13 |
| 07_Logistica_Envios | 6 | 5 | 4 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 22 | 15 | 27 |
| 09_Pedidos_Gestion | 12 | 8 | 7 |
| 10_Obra_Social_Afiliados | 9 | 12 | 11 |
| 11_Reportes | 4 | 2 | 11 |

## Relaciones entre módulos

| Módulo de origen | Módulo de destino | Relaciones |
|---|---|---|
| 04_Ventas_Facturacion | 03_Precios_Descuentos | 10 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 09_Pedidos_Gestion | 10 |
| 04_Ventas_Facturacion | 01_Core_Entidades | 7 |
| 05_Compras_Recepcion | 01_Core_Entidades | 7 |
| 06_Stock_Inventario | 02_Catalogo_Productos | 5 |
| 03_Precios_Descuentos | 02_Catalogo_Productos | 4 |
| 06_Stock_Inventario | 01_Core_Entidades | 4 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 02_Catalogo_Productos | 4 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 04_Ventas_Facturacion | 4 |
| 10_Obra_Social_Afiliados | 01_Core_Entidades | 4 |
| 04_Ventas_Facturacion | 02_Catalogo_Productos | 3 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 01_Core_Entidades | 3 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 05_Compras_Recepcion | 3 |
| 09_Pedidos_Gestion | 01_Core_Entidades | 3 |
| 10_Obra_Social_Afiliados | 03_Precios_Descuentos | 3 |
| 11_Reportes | 03_Precios_Descuentos | 3 |
| 11_Reportes | 10_Obra_Social_Afiliados | 3 |
| 05_Compras_Recepcion | 02_Catalogo_Productos | 2 |
| 06_Stock_Inventario | 05_Compras_Recepcion | 2 |
| 07_Logistica_Envios | 01_Core_Entidades | 2 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 03_Precios_Descuentos | 2 |
| 09_Pedidos_Gestion | 03_Precios_Descuentos | 2 |
| 10_Obra_Social_Afiliados | 02_Catalogo_Productos | 2 |
| 10_Obra_Social_Afiliados | 04_Ventas_Facturacion | 2 |
| 11_Reportes | 02_Catalogo_Productos | 2 |
| 11_Reportes | 04_Ventas_Facturacion | 2 |
| 01_Core_Entidades | 02_Catalogo_Productos | 1 |
| 03_Precios_Descuentos | 01_Core_Entidades | 1 |
| 03_Precios_Descuentos | 04_Ventas_Facturacion | 1 |
| 03_Precios_Descuentos | 09_Pedidos_Gestion | 1 |
| 04_Ventas_Facturacion | 09_Pedidos_Gestion | 1 |
| 05_Compras_Recepcion | 03_Precios_Descuentos | 1 |
| 05_Compras_Recepcion | 04_Ventas_Facturacion | 1 |
| 05_Compras_Recepcion | 06_Stock_Inventario | 1 |
| 06_Stock_Inventario | 08_Devoluciones_Cancelaciones_Reembolsos | 1 |
| 06_Stock_Inventario | 09_Pedidos_Gestion | 1 |
| 07_Logistica_Envios | 02_Catalogo_Productos | 1 |
| 07_Logistica_Envios | 09_Pedidos_Gestion | 1 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 06_Stock_Inventario | 1 |
| 09_Pedidos_Gestion | 02_Catalogo_Productos | 1 |
| 09_Pedidos_Gestion | 04_Ventas_Facturacion | 1 |
| 11_Reportes | 01_Core_Entidades | 1 |

## Tablas más referenciadas

| Tabla | Módulo | Veces |
|---|---|---|
| Entidades | 01_Core_Entidades | 41 |
| ProductosSKU | 02_Catalogo_Productos | 21 |
| Divisas | 03_Precios_Descuentos | 14 |
| Gestiones | 09_Pedidos_Gestion | 9 |
| Facturas | 04_Ventas_Facturacion | 8 |
| ProductosBase | 02_Catalogo_Productos | 6 |
| Ventas | 04_Ventas_Facturacion | 6 |
| remitos | 05_Compras_Recepcion | 6 |
| Categorias | 02_Catalogo_Productos | 5 |
| EstadosGestiones | 09_Pedidos_Gestion | 5 |
| ListasOrigen | 03_Precios_Descuentos | 5 |
| NotasComerciales | 04_Ventas_Facturacion | 5 |
| TiposIdFiscal | 01_Core_Entidades | 5 |
| detallesListaPublico | 03_Precios_Descuentos | 5 |
| MetodosDePago | 04_Ventas_Facturacion | 4 |

## Detalle por módulo

### 01_Core_Entidades (32 tablas)

- **Agenda** (1 columnas) — PK: idAgenda
  - Columnas: idAgenda*
- **AgendasEmails** (2 columnas) — PK: idAgendaMail
  - Relaciones: idAgendaMail→Agenda
  - Columnas: idAgendaMail, email
- **AgendasEntidades** (4 columnas) — PK: idAgendaEntidad
  - Relaciones: idAgenda→Agenda; idEntidad→Entidades; idTipoContacto→TiposDeContacto
  - Columnas: idAgendaEntidad*, idEntidad, idTipoContacto, idAgenda
- **AgendasTelefonos** (2 columnas) — PK: idAgendaTel
  - Relaciones: idAgendaTel→Agenda
  - Columnas: idAgendaTel, telefono
- **Almacenes** (3 columnas) — PK: idAlmacen
  - Relaciones: idEntidadSucursal→Entidades
  - Columnas: idAlmacen*, nombreAlmacen, idEntidadSucursal
- **CentrosMedicos** (2 columnas) — PK: idCentroMedico
  - Relaciones: idCentroMedico→Entidades
  - Columnas: idCentroMedico, nomCentroMedico
- **Ciudades** (3 columnas) — PK: idCiudad
  - Relaciones: idProvincia→Provincias
  - Columnas: idCiudad*, idProvincia, Ciudad
- **Clientes** (8 columnas) — PK: idCliente
  - Relaciones: idCliente→Entidades; idTipoIdFiscal→TiposIdFiscal
  - Columnas: idCliente, idTipoIdFiscal, nroFiscal, nomCliente, apeCliente, estado, fechaAlta, fechaNacimiento
- **condicionesFrenteIVA** (2 columnas) — PK: idCondicionIVA
  - Columnas: idCondicionIVA*, condicion
- **Credenciales** (3 columnas) — PK: idCredencial
  - Relaciones: idUsuario→Usuarios
  - Columnas: idCredencial*, idUsuario, password
- **Domicilios** (8 columnas) — PK: idDomicilio
  - Relaciones: idTipoDomicilio→TiposDomicilio; idCiudad→Ciudades
  - Columnas: idDomicilio*, idTipoDomicilio, calleNombre, calleNumero, dpto, codigoPostal, idCiudad, Barrio
- **DomiciliosEntidades** (3 columnas) — PK: idDomicilio, idEntidad
  - Relaciones: idDomicilio→Domicilios; idEntidad→Entidades
  - Columnas: idDomicilio, idEntidad, estado
- **Empleados** (9 columnas) — PK: idEmpleado
  - Relaciones: idEmpleado→Entidades; idTipoIdFiscal→TiposIdFiscal; idTipoEmpleado→TiposEmpleados
  - Columnas: idEmpleado, idTipoIdFiscal, nomEmp, apeEmp, idTipoEmpleado, estado, nroFiscal, fechaAlta, fechaNacimiento
- **Entidades** (2 columnas) — PK: idEntidad
  - Relaciones: idTipoEntidad→TiposEntidades
  - Columnas: idEntidad*, idTipoEntidad
- **EntidadesDestinatarios** (5 columnas) — PK: idEntidadDestinatario
  - Relaciones: idEntidadDestinatario→Entidades; idTipoIdFiscal→TiposIdFiscal
  - Columnas: idEntidadDestinatario, nomDestinatario, apeDestinatario, idTipoIdFiscal, nroFiscal
- **Medicos** (9 columnas) — PK: idMedico
  - Relaciones: idMedico→Entidades; idTipoFiscal→TiposIdFiscal
  - Columnas: idMedico, nomMedico, apeMedico, matriculaNro, especialidad, idTipoFiscal, nroFiscal, fechaAlta, estado
- **Organizaciones** (4 columnas) — PK: idOrganizacion
  - Relaciones: idOrganizacion→Entidades; idPais→Paises
  - Columnas: idOrganizacion, razonSocial, idPais, estado
- **Paises** (2 columnas) — PK: idPais
  - Columnas: idPais*, Pais
- **ProveedoresEmpresas** (5 columnas) — PK: idProveedorEmpresa
  - Relaciones: idProveedorEmpresa→Entidades
  - Columnas: idProveedorEmpresa, CUIT, estado, razonSocial, fechaAlta
- **ProveedoresPersonas** (8 columnas) — PK: idProveedorPersona
  - Relaciones: idProveedorPersona→Entidades; idTipoIdFiscal→TiposIdFiscal
  - Columnas: idProveedorPersona, idTipoIdFiscal, nroFiscal, nomProv, apeProv, estado, CUIT_CUIL, fechaAlta
- **Provincias** (3 columnas) — PK: idProvincia
  - Relaciones: idPais→Paises
  - Columnas: idProvincia*, idPais, Provincia
- **PuntosDeVenta** (4 columnas) — PK: idPuntoVenta
  - Relaciones: idEntidadSucursal→Entidades
  - Columnas: idPuntoVenta*, idEntidadSucursal, códigoPV, activo
- **RolesOrganizaciones** (2 columnas) — PK: idRolOrg
  - Columnas: idRolOrg*, rol
- **RolesOrgProductos** (4 columnas) — PK: idRolOrgProductos
  - Relaciones: idOrganizacion→Organizaciones; idProductoBase→ProductosBase; idRolOrg→RolesOrganizaciones
  - Columnas: idRolOrgProductos, idRolOrg, idOrganizacion, idProductoBase
- **RolesUsuarios** (2 columnas) — PK: idRol
  - Columnas: idRol*, rol
- **Sucursales** (2 columnas) — PK: idSucursal
  - Relaciones: idSucursal→Entidades
  - Columnas: idSucursal, nomSucursal
- **TiposDeContacto** (2 columnas) — PK: idTipoContacto
  - Columnas: idTipoContacto*, tipoContacto
- **TiposDomicilio** (2 columnas) — PK: idTipoDomicilio
  - Columnas: idTipoDomicilio*, tipoDomicilio
- **TiposEmpleados** (2 columnas) — PK: idTipo
  - Columnas: idTipo*, tipo
- **TiposEntidades** (2 columnas) — PK: idTipoEntidad
  - Columnas: idTipoEntidad*, entidad
- **TiposIdFiscal** (2 columnas) — PK: idTipoIdFiscal
  - Columnas: idTipoIdFiscal*, tipo
- **Usuarios** (4 columnas) — PK: idUsuario
  - Relaciones: idEntidad→Entidades; idRol→RolesUsuarios
  - Columnas: idUsuario, idEntidad, fechaCreacion, idRol

### 02_Catalogo_Productos (31 tablas)

- **Atributos** (5 columnas) — PK: idAtributo
  - Relaciones: idTipoAtributo→TiposAtributos; idUnidadDeMedida→UnidadesDeMedida
  - Columnas: idAtributo*, nombreAtributo, idTipoAtributo, idUnidadDeMedida, activoAtr
- **AtributosOpciones** (4 columnas) — PK: idOpcion
  - Relaciones: idAtributo→Atributos
  - Columnas: idOpcion, idAtributo, valor, activo
- **Categorias** (2 columnas) — PK: idCategoria
  - Columnas: idCategoria*, categoria
- **CategoriasAtributo** (3 columnas) — PK: idCategoria, idAtributo
  - Relaciones: idAtributo→Atributos; idCategoria→Categorias
  - Columnas: idCategoria, idAtributo, obligatorio
- **CategoriasPadres** (2 columnas) — PK: idPadreCategoria, idCategoria
  - Relaciones: idCategoria→Categorias; idPadreCategoria→Categorias
  - Columnas: idCategoria, idPadreCategoria
- **EmpaquesSKUCod** (2 columnas) — PK: idTipoEmpaque
  - Columnas: idTipoEmpaque*, empaque
- **EscalasTemperatura** (3 columnas) — PK: idEscalaTemperatura
  - Columnas: idEscalaTemperatura*, escala, letra
- **FormasGalenicas** (4 columnas) — PK: idFormaGalenica
  - Relaciones: idTipo→TipoFormaGalenica
  - Columnas: idFormaGalenica*, forma, descripcion, idTipo
- **Marcas** (2 columnas) — PK: idMarca
  - Columnas: idMarca*, marca
- **MedicamentosPrincActivo** (6 columnas) — PK: idProductoBase
  - Relaciones: idPrincipioActivo→PrincipiosActivos; idProductoBase→ProductosBase; idUnidadFuerza→UnidadesMedidaFuerza; idUnidadDensidad→UnidadesDensidad
  - Columnas: idProductoBase, idPrincipioActivo, fuerzaCantidad, idUnidadFuerza, densidadCantidad, idUnidadDensidad
- **PrincipiosActivos** (2 columnas) — PK: idPrincipioActivo
  - Columnas: idPrincipioActivo*, principioActivo
- **ProductoAtributo** (7 columnas) — PK: idProductoSKU, idAtributo
  - Relaciones: idOpcion→AtributosOpciones; idProductoSKU→ProductosSKU; idAtributo→Atributos
  - Columnas: idProductoSKU, idAtributo, valorTxt, valorNumero, idOpcion, valorFecha, valorBool
- **ProductosBase** (5 columnas) — PK: idProductoBase
  - Relaciones: idCategoria→Categorias; idMarca→Marcas
  - Columnas: idProductoBase*, idMarca, idCategoria, fechaAlta, productoActivo
- **ProductosFrio** (4 columnas) — PK: idProductoBase
  - Relaciones: idEcalaTempreatura→EscalasTemperatura; idProductoBase→ProductosBase
  - Columnas: idProductoBase, idEcalaTempreatura, tempMaxima, tempMinima
- **ProductosMedicamentos** (5 columnas) — PK: idProductoBase
  - Relaciones: idFormaGalenica→FormasGalenicas; idProductoBase→ProductosBase; idTipoVentaMed→TiposVentaMedicamento; idViaAdm→ViasDeAdministracion
  - Columnas: idProductoBase, idFormaGalenica, idViaAdm, idTipoVentaMed, requiereFrio
- **ProductosNoMedicamentos** (5 columnas) — PK: idProductoBase
  - Relaciones: idCategoria→Categorias; idProductoBase→ProductosBase
  - Columnas: idProductoBase, idCategoria, fechaAlta, productoActivo, requiereFrio
- **ProductosSKU** (10 columnas) — PK: idProductoSKU
  - Relaciones: idProductoBase→ProductosBase; idTipoEnvase→TiposDeEnvases; idUnidadContenido→UnidadesMedidaContenido
  - Columnas: idProductoSKU*, idProductoBase, SKU, idTipoEnvase, contenidoCantidad, idUnidadContenido, requiereLote, requiereVencimiento, esFEFO, estado
- **SKUsCodBarras** (6 columnas) — PK: idCodBarra
  - Relaciones: idProductoSKU→ProductosSKU; idTipoEmpaque→EmpaquesSKUCod; idTipoCodBarra→TiposCodigosBarras
  - Columnas: idCodBarra*, idProductoSKU, idTipoCodBarra, codigo, idTipoEmpaque, esPrimario
- **TipoFormaGalenica** (2 columnas) — PK: idTipo
  - Columnas: idTipo*, tipo
- **TiposAtributos** (2 columnas) — PK: idTipoAtributo
  - Columnas: idTipoAtributo*, tipo
- **TiposCodigosBarras** (2 columnas) — PK: idTipoCodBarra
  - Columnas: idTipoCodBarra*, tipo
- **TiposContactoEnvase** (3 columnas) — PK: idTipoContactoEnvase
  - Columnas: idTipoContactoEnvase*, tipo, descripcion
- **TiposDeEnvases** (5 columnas) — PK: idTipoEnvase
  - Relaciones: idTipoContactoEnvase→TiposContactoEnvase; idMaterialEnvase→TiposMaterialEnvase
  - Columnas: idTipoEnvase*, tipoEnvase, idTipoContactoEnvase, idMaterialEnvase, descripcion
- **TiposMaterialEnvase** (2 columnas) — PK: idTipoMaterial
  - Columnas: idTipoMaterial*, tipo
- **TiposVentaMedicamento** (2 columnas) — PK: idTipoVentaMed
  - Columnas: idTipoVentaMed*, tipo
- **UnidadesDeMedida** (3 columnas) — PK: idUnidadDeMedida
  - Columnas: idUnidadDeMedida*, simbolo, unidad
- **UnidadesDensidad** (3 columnas) — PK: idUnidadDensidad
  - Columnas: idUnidadDensidad*, unidad, simbolo
- **UnidadesMedidaContenido** (3 columnas) — PK: idUnidadContenido
  - Columnas: idUnidadContenido*, unidadMedida, simbolo
- **UnidadesMedidaFuerza** (3 columnas) — PK: idUnidadFuerza
  - Columnas: idUnidadFuerza*, unidadDeMedida, simbolo
- **UnidadesPesos** (3 columnas) — PK: idUnidadMedidaPeso
  - Columnas: idUnidadMedidaPeso*, unidad, simbolo
- **ViasDeAdministracion** (3 columnas) — PK: idViaAdm
  - Columnas: idViaAdm*, via, simbolo

### 03_Precios_Descuentos (12 tablas)

- **descuentos** (6 columnas) — PK: idDescuento
  - Relaciones: idTipoDescuento→tiposDescuentos
  - Columnas: idDescuento, idTipoDescuento, procentaje, estado, fechaInicioVigencia, fechaFinVigencia
- **detallesListaProveedor** (5 columnas) — PK: idDetalleListaProveedor
  - Relaciones: idDivisa→Divisas; idListaPreciosProveedor→ListasOrigen; idProductoSKU→ProductosSKU
  - Columnas: idDetalleListaProveedor*, idListaPreciosProveedor, idProductoSKU, precioCostoProvNeto, idDivisa
- **detallesListaPublico** (5 columnas) — PK: idDetalleListaPublico
  - Relaciones: idDivisa→Divisas; idListaPreciosPublico→ListasOrigen; idProductoSKU→ProductosSKU
  - Columnas: idDetalleListaPublico*, idListaPreciosPublico, idProductoSKU, precioVentaBruto, idDivisa
- **Divisas** (2 columnas) — PK: idDivisa
  - Columnas: idDivisa*, divisa
- **HistorialesPrecios** (12 columnas) — PK: idHistorialPrecio
  - Relaciones: IdDivisa→Divisas; idListaOrigen→ListasOrigen; idMotivo→Motivos; idOrigenTipo→tiposPrecios; idProductoSKU→ProductosSKU; idTipoImpuesto→TiposDeImpuestos
  - Columnas: idHistorialPrecio*, idProductoSKU, idOrigenTipo, idListaOrigen, vigenciaDesde, vigenciaHasta, idMotivo, precioNeto, alicuota, idTipoImpuesto, IdDivisa, observaciones
- **ListaPreciosDescuento** (4 columnas) — PK: idListaPreciosDescuento
  - Columnas: idListaPreciosDescuento*, fechaInicioVigencia, fechaFinVigencia, estado
- **ListaPreciosProveedor** (4 columnas) — PK: idListaPreciosProveedor
  - Relaciones: idListaPreciosProveedor→ListasOrigen; idEntidadProveedor→Entidades
  - Columnas: idListaPreciosProveedor, fechaInicioVigencia, fechaFinVigencia, estado
- **ListaPreciosPublico** (4 columnas) — PK: idListaPreciosPublico
  - Relaciones: idListaPreciosPublico→ListasOrigen
  - Columnas: idListaPreciosPublico, fechaInicioVigencia, fechaFinVigencia, estado
- **ListasOrigen** (2 columnas) — PK: idListaOrigen
  - Columnas: idListaOrigen*, nombreLista
- **productosDescuento** (2 columnas) — PK: idDescuento
  - Relaciones: idDescuento→descuentos; idProductoSKU→ProductosSKU
  - Columnas: idDescuento, idProductoSKU
- **tiposDescuentos** (2 columnas) — PK: idTipoDescuento
  - Columnas: idTipoDescuento*, tipo
- **tiposPrecios** (2 columnas) — PK: idOrigenTipo
  - Columnas: idOrigenTipo*, tipo

### 04_Ventas_Facturacion (20 tablas)

- **DetallesFacturas** (8 columnas) — PK: idDetalleFactura
  - Relaciones: idDetalleListaPrecio→detallesListaPublico; idDivisa→Divisas; idFactura→Facturas; idMetodoPago→MetodosDePago
  - Columnas: idDetalleFactura*, idFactura, idDetalleListaPrecio, cantidad, idMetodoPago, montoPago, idDivisa, observ
- **DetallesFacturasDescuentos** (6 columnas) — PK: IdDetalleFacturaDescuento
  - Relaciones: idDescuento→descuentos; idDivisa→Divisas; idFactura→Facturas; idProductoSKU→ProductosSKU
  - Columnas: IdDetalleFacturaDescuento*, idFactura, idProductoSKU, monto, idDivisa, idDescuento
- **DetallesFacturasImpuestos** (4 columnas) — PK: idDetalleImpuesto
  - Relaciones: idDetalleFactura→DetallesFacturas; idTipoImpuesto→TiposDeImpuestos
  - Columnas: idDetalleImpuesto*, idDetalleFactura, idTipoImpuesto, alicuota
- **DetallesVentaDescuentos** (6 columnas) — PK: IdDetalleVentaDescuento
  - Relaciones: idDescuento→descuentos; idDivisa→Divisas; idFactura→Facturas; idProductoSKU→ProductosSKU
  - Columnas: IdDetalleVentaDescuento*, idFactura, idProductoSKU, cantidad, idDivisa, idDescuento
- **DetallesVentas** (9 columnas) — PK: IdDetalleVenta
  - Relaciones: idDetalleListaPublico→detallesListaPublico; idDivisa→Divisas; idMetodoPago→MetodosDePago; idProductoSKU→ProductosSKU; idVenta→Ventas
  - Columnas: IdDetalleVenta*, idVenta, idProductoSKU, cantidad, idDetalleListaPublico, idMetodoPago, montoPago, observacion, idDivisa
- **DetallesVentasImpuestos** (4 columnas) — PK: idDetalleImpuesto
  - Relaciones: idDetalleVenta→DetallesVentas; idTipoImpuesto→TiposDeImpuestos
  - Columnas: idDetalleImpuesto*, idDetalleVenta, idTipoImpuesto, alicuota
- **estadosNota** (2 columnas) — PK: idEstadoNota
  - Columnas: idEstadoNota, estado
- **EstadosVentas** (2 columnas) — PK: idEstadoVenta
  - Columnas: idEstadoVenta*, estadoVenta
- **Facturas** (10 columnas) — PK: idFactura
  - Relaciones: idCondicionIVA→condicionesFrenteIVA; idEntidadCliente→Entidades; idEntidadSucursal→Entidades; idTipoFactura→TiposFacturas; idPtoVenta→PuntosDeVenta
  - Columnas: idFactura*, idTipoFactura, idPtoVenta, nroFactura, idEntidadCliente, idEntidadSucursal, fechaFactura, idCondicionIVA, CUIT_CUIL, conOOSS
- **HistorialesNotasComerciales** (4 columnas) — PK: idHistorialesNC
  - Relaciones: idEstadoNota→estadosNota; idNota→NotasComerciales
  - Columnas: idHistorialesNC*, idNota, FechaActualiz, idEstadoNota
- **HistorialesVentas** (5 columnas) — PK: idHistVenta
  - Relaciones: idEstadoVenta→EstadosVentas; idVenta→Ventas
  - Columnas: idHistVenta*, idVenta, obeservaciones, fechaActualiz, idEstadoVenta
- **MetodosDePago** (2 columnas) — PK: idMetodoPago
  - Columnas: idMetodoPago*, tipo
- **MotivosNotas** (2 columnas) — PK: idMotivoNota
  - Columnas: idMotivoNota, motivo
- **NotasComerciales** (2 columnas) — PK: idNota
  - Relaciones: idTipoNota→TiposDeNota
  - Columnas: idNota, idTipoNota
- **notasCredito** (7 columnas) — PK: idNotaCredito
  - Relaciones: idMotivoNota→MotivosNotas; idNotaCredito→NotasComerciales; idDivisa→Divisas; idEntidadEmpleado→Entidades; idFactura→Facturas
  - Columnas: idNotaCredito, idFactura, fechaEmision, monto, idDivisa, idMotivoNota, idEntidadEmpleado
- **notasDebito** (7 columnas) — PK: idNotaDebito
  - Relaciones: idMotivoNota→MotivosNotas; idNotaDebito→NotasComerciales; idDivisa→Divisas; idEntidadEmpleado→Entidades; idFactura→Facturas
  - Columnas: idNotaDebito, idFactura, fechaEmision, monto, idDivisa, idMotivoNota, idEntidadEmpleado
- **TiposDeImpuestos** (2 columnas) — PK: idTipoImpuesto
  - Columnas: idTipoImpuesto*, tipo
- **TiposDeNota** (2 columnas) — PK: idTipoNota
  - Columnas: idTipoNota*, tipo
- **TiposFacturas** (2 columnas) — PK: idTipoFactura
  - Columnas: idTipoFactura*, tipo
- **Ventas** (5 columnas) — PK: IdVenta
  - Relaciones: idEntidadEmpleado→Entidades; idFactura→Facturas; idGestion→Gestiones
  - Columnas: IdVenta*, idGestion, idFactura, fechaVenta, idEntidadEmpleado

### 05_Compras_Recepcion (14 tablas)

- **ClasesRemitos** (2 columnas) — PK: idClaseRemito
  - Columnas: idClaseRemito*, clase
- **CondicionesComerciales** (8 columnas) — PK: idCondicion
  - Relaciones: idEntidadSucursalEntrega→Entidades; idMetodoPago→MetodosDePago; idTipoPagoOC→TiposDePagoOC
  - Columnas: idCondicion*, idMetodoPago, plazoEntrega, idTipoPagoOC, montoPago, fechaVencOC, idEntidadSucursalEntrega, descripcion
- **CopiasRemitos** (2 columnas) — PK: idCopiaTipo
  - Columnas: idCopiaTipo*, copia
- **DetallesOc** (7 columnas) — PK: idDetOC
  - Relaciones: idCondicion→CondicionesComerciales; idOrdenCompra→OrdenesDeCompra; idProductoSKU→ProductosSKU; idDetalleListaProveedor→detallesListaProveedor
  - Columnas: idDetOC*, idOrdenCompra, idProductoSKU, idDetalleListaProveedor, cantidad, idCondicion, observacion
- **detallesRemito** (5 columnas) — PK: idDetalleRemito
  - Relaciones: idProductoSKU→ProductosSKU; idRemito→remitos
  - Columnas: idDetalleRemito, idRemito, idProductoSKU, cantidad, observacion
- **EstadosOC** (2 columnas) — PK: idEstado
  - Columnas: idEstado*, estado
- **HistorialesOrdenesCom** (4 columnas) — PK: idHistOC
  - Relaciones: idEstado→EstadosOC; idOC→OrdenesDeCompra
  - Columnas: idHistOC*, idOC, fechActualiz, idEstado
- **HistorialesProveedor** (4 columnas) — PK: idHistorialProveedor
  - Relaciones: idEntidadProveedor→Entidades; idHistorialStock→HistorialesStock; idRemito→remitos
  - Columnas: idHistorialProveedor*, idHistorialStock, idEntidadProveedor, idRemito
- **MotivosOCCancel** (2 columnas) — PK: idMotivoCanc
  - Columnas: idMotivoCanc, motivo
- **OrdenesDeCompra** (4 columnas) — PK: idOrdenCompra
  - Relaciones: idEntidadProveedor→Entidades; idEntidadSucursal→Entidades
  - Columnas: idOrdenCompra*, idEntidadProveedor, idEntidadSucursal, fechaOC
- **remitos** (12 columnas) — PK: idRemito
  - Relaciones: idClaseRemito→ClasesRemitos; idCondicionIVA→condicionesFrenteIVA; idEntidadProveedor→Entidades; idEntidadSucursal→Entidades; idOrdenCompra→OrdenesDeCompra; idTipoRemito→TiposRemitos
  - Columnas: idRemito*, idTipoRemito, idClaseRemito, ptoEmision, nroRemito, idEntidadProveedor, idEntidadSucursal, fechaEmision, fechaVencimiento, idCondicionIVA, leyenda, idOrdenCompra
- **RemitosCopias** (2 columnas) — PK: idRemito, idCopiaTipo
  - Relaciones: idCopiaTipo→CopiasRemitos; idRemito→remitos
  - Columnas: idRemito, idCopiaTipo
- **TiposDePagoOC** (2 columnas) — PK: idTipoPagoOC
  - Columnas: idTipoPagoOC*, tipo
- **TiposRemitos** (2 columnas) — PK: idTipoRemito
  - Columnas: idTipoRemito*, tipo

### 06_Stock_Inventario (10 tablas)

- **EstadosLotes** (2 columnas) — PK: idEstado
  - Columnas: idEstado*, estado
- **HistorialesStock** (6 columnas) — PK: idHistorialStock
  - Relaciones: idEntidadSucursal→Entidades; idLote→Lotes; idTipoOperacion→TiposOperaciones
  - Columnas: idHistorialStock*, idLote, idEntidadSucursal, cantidadAfectada, idTipoOperacion, fechaActualiz
- **Lotes** (9 columnas) — PK: idLote
  - Relaciones: idProductoSKU→ProductosSKU; idRemito→remitos; idUnidadDeMedida→UnidadesDeMedida
  - Columnas: idLote*, idProductoSKU, nroLote, fechaFabricacion, fechaVencimiento, fechaIngreso, cantidadInicialProdSKU, idUnidadDeMedida, idRemito
- **LotesRechazados** (9 columnas) — PK: idLoteRechazado
  - Relaciones: idProductoSKU→ProductosSKU; idRemito→remitos; idUnidadDeMedida→UnidadesDeMedida
  - Columnas: idLoteRechazado, idProductoSKU, nroLote, fechaFabricacion, fechaVencimiento, fechaIngreso, cantidadInicialProdSKU, idUnidadDeMedida, idRemito
- **rechazosStock** (2 columnas) — PK: idValidacionReIngreso, idStockRechazo
  - Relaciones: idStockRechazo→StockRechazados; idValidacionReIngreso→validacionesReIngreso
  - Columnas: idValidacionReIngreso, idStockRechazo
- **ReglasStockPorSKU** (4 columnas) — PK: idReglasStock
  - Relaciones: idProductoSKU→ProductosSKU
  - Columnas: idReglasStock*, idProductoSKU, stockMin, stockMax
- **reingresosStock** (2 columnas) — PK: idValidacionReIngreso
  - Relaciones: idStockLote→StocksLote; idValidacionReIngreso→validacionesReIngreso
  - Columnas: idValidacionReIngreso, idStockLote
- **StockRechazados** (5 columnas) — PK: idStockRechazo
  - Relaciones: idLoteRechazado→LotesRechazados; idAlmacen→Almacenes; idEstado→EstadosLotes
  - Columnas: idStockRechazo, idLoteRechazado, idAlmacen, cantidad, idEstado
- **StocksLote** (6 columnas) — PK: idStockLote
  - Relaciones: idAlmacen→Almacenes; idEstado→EstadosLotes; idLote→Lotes
  - Columnas: idStockLote*, idLote, idAlmacen, cantidadDisponible, cantidadEnEspera, idEstado
- **validacionesReIngreso** (6 columnas) — PK: idValidacionReIngreso
  - Relaciones: idEntidadEmpleado→Entidades; IdIngresoDevolucion→IngresosDevoluciones
  - Columnas: idValidacionReIngreso*, IdIngresoDevolucion, idEntidadEmpleado, fechaValidacion, aprobado, observ

### 07_Logistica_Envios (6 tablas)

- **DetallesEnvios** (7 columnas) — PK: idDetallesEnvios
  - Relaciones: idEnvio→Envios; idUnidadMedidaPeso→UnidadesPesos
  - Columnas: idDetallesEnvios*, idEnvio, nroBulto, cantidadBultos, esFragil, peso, idUnidadMedidaPeso
- **Envios** (7 columnas) — PK: idEnvio
  - Relaciones: idEntidadDestinatario→Entidades; idEntidadEmpresaLog→LogisticaEmpresas; idGestion→Gestiones; idMotivoEnvio→MotivosEnvios
  - Columnas: idEnvio, idGestion, idMotivoEnvio, fechaSolicitud, idEntidadDestinatario, codigoSeguimiento, idEntidadEmpresaLog
- **EstadosEnvios** (2 columnas) — PK: idEstadoEnvio
  - Columnas: idEstadoEnvio*, estadoEnvio
- **HistorialesEnvios** (4 columnas) — PK: idHistorialEnvio
  - Relaciones: idEnvio→Envios; idEstadoEnvio→EstadosEnvios
  - Columnas: idHistorialEnvio*, idEnvio, fechaActualiz, idEstadoEnvio
- **LogisticaEmpresas** (4 columnas) — PK: idEntidadEmpresaLog
  - Relaciones: idEntidadEmpresaLog→Entidades
  - Columnas: idEntidadEmpresaLog, CUIT, estado, razonSocial
- **MotivosEnvios** (2 columnas) — PK: idMotivoEnvio
  - Columnas: idMotivoEnvio*, motivo

### 08_Devoluciones_Cancelaciones_Reembolsos (22 tablas)

- **Cancelaciones** (3 columnas) — PK: idCancelacion
  - Relaciones: idCancelacion→Gestiones; idMotivoCancel→MotivosCancelaciones
  - Columnas: idCancelacion, fechaSolicitud, idMotivoCancel
- **DetalleIngresosDevolucion** (6 columnas) — PK: IdDetalleIngresoDev
  - Relaciones: IdIngresoDevolucion→IngresosDevoluciones; idLote→Lotes; IdProductoSKU→ProductosSKU
  - Columnas: IdDetalleIngresoDev*, IdIngresoDevolucion, idLote, IdProductoSKU, cantidad, observ
- **DetallesCancelaciones** (6 columnas) — PK: idDetCancelac
  - Relaciones: idHistOC→HistorialesOrdenesCom; idMotivo→MotivosOCCancel
  - Columnas: idDetCancelac*, idHistOC, idMotivo, observ, valorCancelado, cantidadCancelada
- **DetallesDevoluciones** (7 columnas) — PK: idDetDevolucion
  - Relaciones: idMotivo→MotivosDevolucionesProveedor; idProductoSKU→ProductosSKU; idProductoDevuelto→SolicitudesDevoluciones
  - Columnas: idDetDevolucion*, idProductoDevuelto, idMotivo, observ, valorInsDevuelto, cantidadInsDevuelto, idProductoSKU
- **DetallesDevolucionVenta** (6 columnas) — PK: idDetalleDevolucion
  - Relaciones: idDetalleListaPublico→detallesListaPublico; idDevolucion→DevolucionesSolicitadas; idProductoSKU→ProductosSKU
  - Columnas: idDetalleDevolucion*, idDevolucion, idProductoSKU, idDetalleListaPublico, cantidadProductoSKU, observaciones
- **DetallesReembolsos** (7 columnas) — PK: idDetalleReembolso
  - Relaciones: idMetodoReembolso→MetodosReembolsos; idDivisa→Divisas; idProductoSKU→ProductosSKU; idReembolsoRealizado→ReembolsosRealizados
  - Columnas: idDetalleReembolso, idReembolsoRealizado, idMetodoReembolso, idProductoSKU, cantidadProductoSKU, precioVenta, idDivisa
- **DevolucionesRealizadas** (5 columnas) — PK: idDevolucionRealizada
  - Relaciones: idDevolucion→DevolucionesSolicitadas; idNotaCredito→NotasComerciales; idEntidadCliente→Entidades
  - Columnas: idDevolucionRealizada, idDevolucion, idEntidadCliente, fechaDevolucion, idNotaCredito
- **DevolucionesSolicitadas** (4 columnas) — PK: idDevolucion
  - Relaciones: idMotivoDevolucion→MotivosDevolucionesCliente; idDevolucion→Gestiones; idVenta→Ventas
  - Columnas: idDevolucion, idVenta, fechaSolicitud, idMotivoDevolucion
- **HistorialesCancelaciones** (4 columnas) — PK: idHistorialCancelacion
  - Relaciones: idCancelacion→Cancelaciones; idEstadoGestion→EstadosGestiones
  - Columnas: idHistorialCancelacion*, idCancelacion, fechaActualiz, idEstadoGestion
- **HistorialesDevolucionesCliente** (4 columnas) — PK: idHistorialDevolucion
  - Relaciones: idEstadoGestion→EstadosGestiones; idGestion→Gestiones
  - Columnas: idHistorialDevolucion*, idGestion, fechaActualiz, idEstadoGestion
- **HistorialesDevolucionesProveedor** (4 columnas) — PK: idHistDev
  - Relaciones: idEstado→EstadosGestiones; idProductoDevuelto→SolicitudesDevoluciones
  - Columnas: idHistDev*, idProductoDevuelto, idEstado, fechaActualiz
- **HistorialesReembolsos** (4 columnas) — PK: idHistorialReembolso
  - Relaciones: idEstadoGestion→EstadosGestiones; idReembolso→ReembolsosSolicitados
  - Columnas: idHistorialReembolso*, idReembolso, fechaActualiz, idEstadoGestion
- **HistorialIngresosDevoluciones** (5 columnas) — PK: IdHistoriaIngresolDev
  - Relaciones: idEstadoIngresoDevol→EstadosGestiones; IdIngresoDevolucion→IngresosDevoluciones
  - Columnas: IdHistoriaIngresolDev*, IdIngresoDevolucion, observ, fechaActualiz, idEstadoIngresoDevol
- **IngresosDevoluciones** (4 columnas) — PK: IdIngresoDevolucion
  - Relaciones: IdEntidadEmpleado→Entidades; idGestion→Gestiones
  - Columnas: IdIngresoDevolucion*, IdEntidadEmpleado, fechaIngreso, idGestion
- **MetodosReembolsos** (2 columnas) — PK: idMetodoReembolso
  - Columnas: idMetodoReembolso, metodo
- **MotivosCancelaciones** (2 columnas) — PK: idMotivoCancel
  - Columnas: idMotivoCancel, descripcion
- **MotivosDevolucionesCliente** (2 columnas) — PK: idMotivoDev
  - Columnas: idMotivoDev, motivo
- **MotivosDevolucionesProveedor** (2 columnas) — PK: idMotivoDev
  - Columnas: idMotivoDev, motivo
- **motivosReembolsos** (2 columnas) — PK: idMotivoReembolso
  - Columnas: idMotivoReembolso, motivoReembolso
- **ReembolsosRealizados** (5 columnas) — PK: idReembolsoRealizado
  - Relaciones: idEntidadCliente→Entidades; idNotaCredito→NotasComerciales; idReembolso→ReembolsosSolicitados
  - Columnas: idReembolsoRealizado*, idReembolso, idEntidadCliente, fechaReembolso, idNotaCredito
- **ReembolsosSolicitados** (4 columnas) — PK: idReembolso
  - Relaciones: idMotivoReembolso→motivosReembolsos; idReembolso→Gestiones; idVenta→Ventas
  - Columnas: idReembolso*, idVenta, fechaSolicitud, idMotivoReembolso
- **SolicitudesDevoluciones** (3 columnas) — PK: idProductoDevuelto
  - Relaciones: idRemito→remitos
  - Columnas: idProductoDevuelto*, fechaSolicitud, idRemito

### 09_Pedidos_Gestion (12 tablas)

- **Autorizaciones** (5 columnas) — PK: idAutorizacion
  - Relaciones: idEntidadEmpleado→Entidades
  - Columnas: idAutorizacion*, fechaRealizada, observ, idEntidadEmpleado, autorizado
- **AutorizacionesPorGestiones** (2 columnas) — PK: idAutorizacion, idGestion
  - Relaciones: idAutorizacion→Autorizaciones; idGestion→Gestiones
  - Columnas: idAutorizacion, idGestion
- **CanalesDeIngreso** (2 columnas) — PK: idCanalDeIngreso
  - Columnas: idCanalDeIngreso*, canalIngreo
- **DetallesDePedidos** (9 columnas) — PK: idDetallePedido
  - Relaciones: idDetalleListaPublico→detallesListaPublico; idDivisa→Divisas; idMetodoPago→MetodosDePago; idPedido→Pedidos; idProductoSKU→ProductosSKU
  - Columnas: idDetallePedido*, idPedido, idProductoSKU, cantidad, idDetalleListaPublico, idMetodoPago, montoPago, observ, idDivisa
- **EstadosGestiones** (2 columnas) — PK: idEstadoGestion
  - Columnas: idEstadoGestion, estado
- **EstadosPedidos** (2 columnas) — PK: idEstadoPedido
  - Columnas: idEstadoPedido*, estadoPedido
- **Gestiones** (2 columnas) — PK: idGestion
  - Relaciones: idGestionTipo→GestionesTipo
  - Columnas: idGestion*, idGestionTipo
- **GestionesTipo** (2 columnas) — PK: idGestionTipo
  - Columnas: idGestionTipo*, gestion
- **HistorialesPedidos** (5 columnas) — PK: idHistPedido
  - Relaciones: idEstadoPedido→EstadosPedidos; idPedido→Pedidos
  - Columnas: idHistPedido*, idPedido, fechaActualiz, idEstadoPedido, observaciones
- **Motivos** (2 columnas) — PK: idMotivo
  - Columnas: idMotivo*, motivo
- **Pedidos** (6 columnas) — PK: idPedido
  - Relaciones: idCanalDeIngreso→CanalesDeIngreso; idEntidadCliente→Entidades; idEntidadSucursal→Entidades; idPedido→Gestiones
  - Columnas: idPedido, idEntidadCliente, fechaPedido, idEntidadSucursal, requiereEnvio, idCanalDeIngreso
- **TiposOperaciones** (2 columnas) — PK: idTipoOperacion
  - Columnas: idTipoOperacion*, tipo

### 10_Obra_Social_Afiliados (9 tablas)

- **Afiliados** (4 columnas) — PK: idAfiliado
  - Relaciones: idEntidadCliente→Entidades; idObraSocial→obrasSociales
  - Columnas: idAfiliado*, idObraSocial, idEntidadCliente, nroAfiliado
- **DetallesFacturasOOSS** (6 columnas) — PK: IdDetalleFacturaOOSS
  - Relaciones: idFacturaOOSS→FacturasOOSS; idProductoObraSocial→DetallesPreciosProdOOSS; idDivisa→Divisas
  - Columnas: IdDetalleFacturaOOSS*, idFacturaOOSS, idProductoObraSocial, monto, observ, idDivisa
- **DetallesPreciosProdOOSS** (5 columnas) — PK: idProductoObraSocial
  - Relaciones: idListaPreciosDescuento→ListaPreciosDescuento; idPlanObraSocial→planesObraSocial; idDetalleListaPublico→detallesListaPublico
  - Columnas: idProductoObraSocial*, idListaPreciosDescuento, porcentajeCobertura, idPlanObraSocial, idDetalleListaPublico
- **DetallesVentasOOSS** (5 columnas) — PK: IdDetalleVentaOOSS
  - Relaciones: idProductoObraSocial→DetallesPreciosProdOOSS; idVentaOOSS→VentasOOSS
  - Columnas: IdDetalleVentaOOSS*, idVentaOOSS, idProductoObraSocial, cantidad, observ
- **FacturasOOSS** (5 columnas) — PK: IdFacturaOOSS
  - Relaciones: idAfiliado→Afiliados; idFactura→Facturas; idReceta→RecetasMedicas
  - Columnas: IdFacturaOOSS*, idFactura, idAfiliado, codigoAutorizacion, idReceta
- **obrasSociales** (4 columnas) — PK: idObraSocial
  - Columnas: idObraSocial, cuitObraSocial, nomObraSocial, fechaAlta
- **planesObraSocial** (3 columnas) — PK: idPlanObraSocial
  - Relaciones: idObraSocial→obrasSociales
  - Columnas: idPlanObraSocial*, idObraSocial, nomPlan
- **RecetasMedicas** (10 columnas) — PK: idReceta
  - Relaciones: idEntidadMedico→Entidades; idEntidadCliente→Entidades; idEntidadCentroMedico→Entidades; idFormaGalenica→FormasGalenicas; idObraSocial→obrasSociales; idPrincipioActivo→PrincipiosActivos
  - Columnas: idReceta*, idEntidadMedico, idEntidadCliente, idObraSocial, idEntidadCentroMedico, dxTLibre, rpTLibre, idPrincipioActivo, cantidadFormaGalenica, idFormaGalenica
- **VentasOOSS** (5 columnas) — PK: IdVentaOSS
  - Relaciones: idAfiliado→Afiliados; idReceta→RecetasMedicas; idVenta→Ventas
  - Columnas: IdVentaOSS*, idVenta, idAfiliado, codigoAutorizacion, idReceta

### 11_Reportes (4 tablas)

- **detallesReporteAfiliados** (11 columnas) — PK: idDetRepotAfiliado
  - Relaciones: idAfiliado→Afiliados; idDescuento→descuentos; idDivisa→Divisas; idProductoSKU→ProductosSKU; idReceta→RecetasMedicas; idReporteAfiliado→ReportesAfiliados; idVenta→Ventas
  - Columnas: idDetRepotAfiliado, idProductoSKU, observacion, idAfiliado, idReporteAfiliado, cantidadProdSKU, idDescuento, montoReintegro, idReceta, idVenta, idDivisa
- **detallesReporteFacturacion** (8 columnas) — PK: idDetRepotFactura
  - Relaciones: idDivisa→Divisas; idFactura→Facturas; idProductoSKU→ProductosSKU; idReporteFactura→ReportesFacturacion
  - Columnas: idDetRepotFactura, idReporteFactura, idFactura, idProductoSKU, precioVentaNeto, observacion, cantidadProdSKU, idDivisa
- **ReportesAfiliados** (3 columnas) — PK: idReporteAfiliado
  - Relaciones: idObraSocial→obrasSociales
  - Columnas: idReporteAfiliado*, fechaCreacion, idObraSocial
- **ReportesFacturacion** (3 columnas) — PK: idReporteFactura
  - Relaciones: idEntidadCliente→Entidades
  - Columnas: idReporteFactura*, fechaCreacion, idEntidadCliente
