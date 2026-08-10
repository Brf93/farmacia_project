# Indice de Base de Datos - FarmaciaV2_5

Generado automaticamente a partir de `FarmaciaV2_5_Project/dbo/Tables` (172 tablas, 709 columnas, 267 foreign keys).

## Resumen por modulo propuesto

| Modulo | # Tablas | FKs internas | FKs hacia afuera |
|---|---|---|---|
| 01_Core_Entidades | 32 | 35 | 1 |
| 02_Catalogo_Productos | 31 | 30 | 0 |
| 03_Precios_Descuentos | 13 | 11 | 9 |
| 04_Ventas_Facturacion | 20 | 19 | 21 |
| 05_Compras_Proveedores | 7 | 3 | 8 |
| 06_Stock_Inventario | 10 | 8 | 13 |
| 07_Logistica_Envios | 13 | 10 | 9 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 21 | 11 | 27 |
| 09_Pedidos_Gestion | 12 | 8 | 7 |
| 10_Obra_Social_Afiliados | 9 | 12 | 12 |
| 11_Reportes | 4 | 2 | 11 |

## Dependencias cruzadas entre modulos (quien apunta a quien)

| Modulo origen | Modulo destino | # FKs |
|---|---|---|
| 08_Devoluciones_Cancelaciones_Reembolsos | 09_Pedidos_Gestion | 10 |
| 04_Ventas_Facturacion | 03_Precios_Descuentos | 10 |
| 04_Ventas_Facturacion | 01_Core_Entidades | 7 |
| 07_Logistica_Envios | 01_Core_Entidades | 5 |
| 06_Stock_Inventario | 02_Catalogo_Productos | 5 |
| 10_Obra_Social_Afiliados | 01_Core_Entidades | 4 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 02_Catalogo_Productos | 4 |
| 10_Obra_Social_Afiliados | 03_Precios_Descuentos | 4 |
| 03_Precios_Descuentos | 02_Catalogo_Productos | 4 |
| 06_Stock_Inventario | 01_Core_Entidades | 4 |
| 09_Pedidos_Gestion | 01_Core_Entidades | 3 |
| 04_Ventas_Facturacion | 02_Catalogo_Productos | 3 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 01_Core_Entidades | 3 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 04_Ventas_Facturacion | 3 |
| 05_Compras_Proveedores | 01_Core_Entidades | 3 |
| 11_Reportes | 10_Obra_Social_Afiliados | 3 |
| 11_Reportes | 03_Precios_Descuentos | 3 |
| 03_Precios_Descuentos | 04_Ventas_Facturacion | 2 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 05_Compras_Proveedores | 2 |
| 09_Pedidos_Gestion | 03_Precios_Descuentos | 2 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 03_Precios_Descuentos | 2 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 07_Logistica_Envios | 2 |
| 07_Logistica_Envios | 02_Catalogo_Productos | 2 |
| 05_Compras_Proveedores | 03_Precios_Descuentos | 2 |
| 10_Obra_Social_Afiliados | 04_Ventas_Facturacion | 2 |
| 06_Stock_Inventario | 07_Logistica_Envios | 2 |
| 10_Obra_Social_Afiliados | 02_Catalogo_Productos | 2 |
| 11_Reportes | 02_Catalogo_Productos | 2 |
| 11_Reportes | 04_Ventas_Facturacion | 2 |
| 03_Precios_Descuentos | 01_Core_Entidades | 1 |
| 03_Precios_Descuentos | 05_Compras_Proveedores | 1 |
| 08_Devoluciones_Cancelaciones_Reembolsos | 06_Stock_Inventario | 1 |
| 09_Pedidos_Gestion | 04_Ventas_Facturacion | 1 |
| 09_Pedidos_Gestion | 02_Catalogo_Productos | 1 |
| 05_Compras_Proveedores | 02_Catalogo_Productos | 1 |
| 07_Logistica_Envios | 09_Pedidos_Gestion | 1 |
| 03_Precios_Descuentos | 09_Pedidos_Gestion | 1 |
| 05_Compras_Proveedores | 06_Stock_Inventario | 1 |
| 05_Compras_Proveedores | 07_Logistica_Envios | 1 |
| 06_Stock_Inventario | 09_Pedidos_Gestion | 1 |
| 11_Reportes | 01_Core_Entidades | 1 |
| 01_Core_Entidades | 02_Catalogo_Productos | 1 |
| 04_Ventas_Facturacion | 09_Pedidos_Gestion | 1 |
| 07_Logistica_Envios | 05_Compras_Proveedores | 1 |
| 06_Stock_Inventario | 08_Devoluciones_Cancelaciones_Reembolsos | 1 |

## Tablas mas referenciadas (hubs del modelo)

| Tabla | Modulo | Veces referenciada |
|---|---|---|
| Entidades | 01_Core_Entidades | 40 |
| ProductosSKU | 02_Catalogo_Productos | 20 |
| Divisas | 03_Precios_Descuentos | 14 |
| Gestiones | 09_Pedidos_Gestion | 8 |
| Facturas | 04_Ventas_Facturacion | 8 |
| Ventas | 04_Ventas_Facturacion | 6 |
| remitos | 07_Logistica_Envios | 6 |
| ProductosBase | 02_Catalogo_Productos | 6 |
| Categorias | 02_Catalogo_Productos | 5 |
| TiposIdFiscal | 01_Core_Entidades | 5 |
| detallesListaPublico | 03_Precios_Descuentos | 5 |
| EstadosGestiones | 09_Pedidos_Gestion | 5 |
| ListasOrigen | 03_Precios_Descuentos | 5 |
| obrasSociales | 10_Obra_Social_Afiliados | 4 |
| MetodosDePago | 04_Ventas_Facturacion | 4 |

---

## Detalle por modulo

### 01_Core_Entidades  (32 tablas)

- **Agenda** (1 cols) — PK: idAgenda
  - Columnas: idAgenda*
- **AgendasEmails** (2 cols) — PK: (sin PK)
  - FKs: idAgendaMail→Agenda
  - Columnas: idAgendaMail, email
- **AgendasEntidades** (4 cols) — PK: idAgendaEntidad
  - FKs: idAgenda→Agenda; idEntidad→Entidades; idTipoContacto→TiposDeContacto
  - Columnas: idAgendaEntidad*, idEntidad, idTipoContacto, idAgenda
- **AgendasTelefonos** (2 cols) — PK: (sin PK)
  - FKs: idAgendaTel→Agenda
  - Columnas: idAgendaTel, telefono
- **Almacenes** (3 cols) — PK: idAlmacen
  - FKs: idEntidadSucursal→Entidades
  - Columnas: idAlmacen*, nombreAlmacen, idEntidadSucursal
- **CentrosMedicos** (2 cols) — PK: idCentroMedico
  - FKs: idCentroMedico→Entidades
  - Columnas: idCentroMedico*, nomCentroMedico
- **Ciudades** (3 cols) — PK: idCiudad
  - FKs: idProvincia→Provincias
  - Columnas: idCiudad*, idProvincia, Ciudad
- **Clientes** (8 cols) — PK: idCliente
  - FKs: idCliente→Entidades; idTipoIdFiscal→TiposIdFiscal
  - Columnas: idCliente*, idTipoIdFiscal, nroFiscal, nomCliente, apeCliente, estado, fechaAlta, fechaNacimiento
- **Credenciales** (3 cols) — PK: idCredencial
  - FKs: idUsuario→Usuarios
  - Columnas: idCredencial*, idUsuario, password
- **Domicilios** (8 cols) — PK: idDomicilio
  - FKs: idTipoDomicilio→TiposDomicilio; idCiudad→Ciudades
  - Columnas: idDomicilio*, idTipoDomicilio, calleNombre, calleNumero, dpto, codigoPostal, idCiudad, Barrio
- **DomiciliosEntidades** (3 cols) — PK: idDomicilio, idEntidad
  - FKs: idDomicilio→Domicilios; idEntidad→Entidades
  - Columnas: idDomicilio*, idEntidad*, estado
- **Empleados** (9 cols) — PK: idEmpleado
  - FKs: idEmpleado→Entidades; idTipoIdFiscal→TiposIdFiscal; idTipoEmpleado→TiposEmpleados
  - Columnas: idEmpleado*, idTipoIdFiscal, nomEmp, apeEmp, idTipoEmpleado, estado, nroFiscal, fechaAlta, fechaNacimiento
- **Entidades** (2 cols) — PK: idEntidad
  - FKs: idTipoEntidad→TiposEntidades
  - Columnas: idEntidad*, idTipoEntidad
- **EntidadesDestinatarios** (5 cols) — PK: (sin PK)
  - FKs: idEntidadDestinatario→Entidades; idTipoIdFiscal→TiposIdFiscal
  - Columnas: idEntidadDestinatario, nomDestinatario, apeDestinatario, idTipoIdFiscal, nroFiscal
- **Medicos** (9 cols) — PK: idMedico
  - FKs: idMedico→Entidades; idTipoFiscal→TiposIdFiscal
  - Columnas: idMedico*, nomMedico, apeMedico, matriculaNro, especialidad, idTipoFiscal, nroFiscal, fechaAlta, estado
- **Organizaciones** (4 cols) — PK: idOrganizacion
  - FKs: idOrganizacion→Entidades; idPais→Paises
  - Columnas: idOrganizacion*, razonSocial, idPais, estado
- **Paises** (2 cols) — PK: idPais
  - Columnas: idPais*, Pais
- **ProveedoresEmpresas** (5 cols) — PK: idProveedorEmpresa
  - FKs: idProveedorEmpresa→Entidades
  - Columnas: idProveedorEmpresa*, CUIT, estado, razonSocial, fechaAlta
- **ProveedoresPersonas** (8 cols) — PK: idProveedorPersona
  - FKs: idProveedorPersona→Entidades; idTipoIdFiscal→TiposIdFiscal
  - Columnas: idProveedorPersona*, idTipoIdFiscal, nroFiscal, nomProv, apeProv, estado, CUIT_CUIL, fechaAlta
- **Provincias** (3 cols) — PK: idProvincia
  - FKs: idPais→Paises
  - Columnas: idProvincia*, idPais, Provincia
- **PuntosDeVenta** (4 cols) — PK: idPuntoVenta
  - FKs: idEntidadSucursal→Entidades
  - Columnas: idPuntoVenta*, idEntidadSucursal, códigoPV, activo
- **RolesOrgProductos** (4 cols) — PK: (sin PK)
  - FKs: idOrganizacion→Organizaciones; idProductoBase→ProductosBase; idRolOrg→RolesOrganizaciones
  - Columnas: idRolOrgProductos, idRolOrg, idOrganizacion, idProductoBase
- **RolesOrganizaciones** (2 cols) — PK: idRolOrg
  - Columnas: idRolOrg*, rol
- **RolesUsuarios** (2 cols) — PK: idRol
  - Columnas: idRol*, rol
- **Sucursales** (2 cols) — PK: idSucursal
  - FKs: idSucursal→Entidades
  - Columnas: idSucursal*, nomSucursal
- **TiposDeContacto** (2 cols) — PK: idTipoContacto
  - Columnas: idTipoContacto*, tipoContacto
- **TiposDomicilio** (2 cols) — PK: idTipoDomicilio
  - Columnas: idTipoDomicilio*, tipoDomicilio
- **TiposEmpleados** (2 cols) — PK: idTipo
  - Columnas: idTipo*, tipo
- **TiposEntidades** (2 cols) — PK: idTipoEntidad
  - Columnas: idTipoEntidad*, entidad
- **TiposIdFiscal** (2 cols) — PK: idTipoIdFiscal
  - Columnas: idTipoIdFiscal*, tipo
- **Usuarios** (4 cols) — PK: idUsuario
  - FKs: idEntidad→Entidades; idRol→RolesUsuarios
  - Columnas: idUsuario*, idEntidad, fechaCreacion, idRol
- **condicionesFrenteIVA** (2 cols) — PK: idCondicionIVA
  - Columnas: idCondicionIVA*, condicion

### 02_Catalogo_Productos  (31 tablas)

- **Atributos** (5 cols) — PK: idAtributo
  - FKs: idTipoAtributo→TiposAtributos; idUnidadDeMedida→UnidadesDeMedida
  - Columnas: idAtributo*, nombreAtributo, idTipoAtributo, idUnidadDeMedida, activoAtr
- **AtributosOpciones** (4 cols) — PK: (sin PK)
  - FKs: idAtributo→Atributos
  - Columnas: idOpcion, idAtributo, valor, activo
- **Categorias** (2 cols) — PK: idCategoria
  - Columnas: idCategoria*, categoria
- **CategoriasAtributo** (3 cols) — PK: idCategoria, idAtributo
  - FKs: idAtributo→Atributos; idCategoria→Categorias
  - Columnas: idCategoria*, idAtributo*, obligatorio
- **CategoriasPadres** (2 cols) — PK: idPadreCategoria, idCategoria
  - FKs: idCategoria→Categorias; idPadreCategoria→Categorias
  - Columnas: idCategoria*, idPadreCategoria*
- **EmpaquesSKUCod** (2 cols) — PK: idTipoEmpaque
  - Columnas: idTipoEmpaque*, empaque
- **EscalasTemperatura** (3 cols) — PK: idEscalaTemperatura
  - Columnas: idEscalaTemperatura*, escala, letra
- **FormasGalenicas** (4 cols) — PK: idFormaGalenica
  - FKs: idTipo→TipoFormaGalenica
  - Columnas: idFormaGalenica*, forma, descripcion, idTipo
- **Marcas** (2 cols) — PK: idMarca
  - Columnas: idMarca*, marca
- **MedicamentosPrincActivo** (6 cols) — PK: (sin PK)
  - FKs: idPrincipioActivo→PrincipiosActivos; idProductoBase→ProductosBase; idUnidadFuerza→UnidadesMedidaFuerza; idUnidadDensidad→UnidadesDensidad
  - Columnas: idProductoBase, idPrincipioActivo, fuerzaCantidad, idUnidadFuerza, densidadCantidad, idUnidadDensidad
- **PrincipiosActivos** (2 cols) — PK: idPrincipioActivo
  - Columnas: idPrincipioActivo*, principioActivo
- **ProductoAtributo** (7 cols) — PK: (sin PK)
  - FKs: idAtributo→Atributos
  - Columnas: idProductoSKU, idAtributo, valorTxt, valorNumero, idOpcion, valorFecha, valorBool
- **ProductosBase** (5 cols) — PK: idProductoBase
  - FKs: idCategoria→Categorias; idMarca→Marcas
  - Columnas: idProductoBase*, idMarca, idCategoria, fechaAlta, productoActivo
- **ProductosFrio** (4 cols) — PK: idProductoBase
  - FKs: idEcalaTempreatura→EscalasTemperatura; idProductoBase→ProductosBase
  - Columnas: idProductoBase*, idEcalaTempreatura, tempMaxima, tempMinima
- **ProductosMedicamentos** (5 cols) — PK: (sin PK)
  - FKs: idFormaGalenica→FormasGalenicas; idProductoBase→ProductosBase; idTipoVentaMed→TiposVentaMedicamento; idViaAdm→ViasDeAdministracion
  - Columnas: idProductoBase, idFormaGalenica, idViaAdm, idTipoVentaMed, requiereFrio
- **ProductosNoMedicamentos** (5 cols) — PK: (sin PK)
  - FKs: idCategoria→Categorias; idProductoBase→ProductosBase
  - Columnas: idProductoBase, idCategoria, fechaAlta, productoActivo, requiereFrio
- **ProductosSKU** (10 cols) — PK: idProductoSKU
  - FKs: idProductoBase→ProductosBase; idTipoEnvase→TiposDeEnvases; idUnidadContenido→UnidadesMedidaContenido
  - Columnas: idProductoSKU*, idProductoBase, SKU, idTipoEnvase, contenidoCantidad, idUnidadContenido, requiereLote, requiereVencimiento, esFEFO, estado
- **SKUsCodBarras** (6 cols) — PK: idCodBarra
  - FKs: idProductoSKU→ProductosSKU; idTipoEmpaque→EmpaquesSKUCod; idTipoCodBarra→TiposCodigosBarras
  - Columnas: idCodBarra*, idProductoSKU, idTipoCodBarra, codigo, idTipoEmpaque, esPrimario
- **TipoFormaGalenica** (2 cols) — PK: (sin PK)
  - Columnas: idTipo, tipo
- **TiposAtributos** (2 cols) — PK: idTipoAtributo
  - Columnas: idTipoAtributo*, tipo
- **TiposCodigosBarras** (2 cols) — PK: idTipoCodBarra
  - Columnas: idTipoCodBarra*, tipo
- **TiposContactoEnvase** (3 cols) — PK: idTipoContactoEnvase
  - Columnas: idTipoContactoEnvase*, tipo, descripcion
- **TiposDeEnvases** (5 cols) — PK: idTipoEnvase
  - FKs: idTipoContactoEnvase→TiposContactoEnvase
  - Columnas: idTipoEnvase*, tipoEnvase, idTipoContactoEnvase, idMaterialEnvase, descripcion
- **TiposMaterialEnvase** (2 cols) — PK: idTipoMaterial
  - Columnas: idTipoMaterial*, tipo
- **TiposVentaMedicamento** (2 cols) — PK: idTipoVentaMed
  - Columnas: idTipoVentaMed*, tipo
- **UnidadesDeMedida** (3 cols) — PK: idUnidadDeMedida
  - Columnas: idUnidadDeMedida*, simbolo, unidad
- **UnidadesDensidad** (3 cols) — PK: idUnidadDensidad
  - Columnas: idUnidadDensidad*, unidad, simbolo
- **UnidadesMedidaContenido** (3 cols) — PK: idUnidadContenido
  - Columnas: idUnidadContenido*, unidadMedida, simbolo
- **UnidadesMedidaFuerza** (3 cols) — PK: idUnidadFuerza
  - Columnas: idUnidadFuerza*, unidadDeMedida, simbolo
- **UnidadesPesos** (3 cols) — PK: idUnidadMedidaPeso
  - Columnas: idUnidadMedidaPeso*, unidad, simbolo
- **ViasDeAdministracion** (3 cols) — PK: idViaAdm
  - Columnas: idViaAdm*, via, simbolo

### 03_Precios_Descuentos  (13 tablas)

- **CondicionesComerciales** (8 cols) — PK: idCondicion
  - FKs: idEntidadSucursalEntrega→Entidades; idMetodoPago→MetodosDePago; idTipoPagoOC→TiposDePagoOC
  - Columnas: idCondicion*, idMetodoPago, plazoEntrega, idTipoPagoOC, montoPago, fechaVencOC, idEntidadSucursalEntrega, descripcion
- **Divisas** (2 cols) — PK: idDivisa
  - Columnas: idDivisa*, divisa
- **HistorialesPrecios** (12 cols) — PK: idHistorialPrecio
  - FKs: IdDivisa→Divisas; idListaOrigen→ListasOrigen; idMotivo→Motivos; idOrigenTipo→tiposPrecios; idProductoSKU→ProductosSKU; idTipoImpuesto→TiposDeImpuestos
  - Columnas: idHistorialPrecio*, idProductoSKU, idOrigenTipo, idListaOrigen, vigenciaDesde, vigenciaHasta, idMotivo, precioNeto, alicuota, idTipoImpuesto, IdDivisa, observaciones
- **ListaPreciosDescuento** (4 cols) — PK: idListaPreciosDescuento
  - Columnas: idListaPreciosDescuento*, fechaInicioVigencia, fechaFinVigencia, estado
- **ListaPreciosProveedor** (4 cols) — PK: idListaPreciosProveedor
  - FKs: idListaPreciosProveedor→ListasOrigen
  - Columnas: idListaPreciosProveedor*, fechaInicioVigencia, fechaFinVigencia, estado
- **ListaPreciosPublico** (4 cols) — PK: idListaPreciosPublico
  - FKs: idListaPreciosPublico→ListasOrigen
  - Columnas: idListaPreciosPublico*, fechaInicioVigencia, fechaFinVigencia, estado
- **ListasOrigen** (2 cols) — PK: idListaOrigen
  - Columnas: idListaOrigen*, nombreLista
- **descuentos** (6 cols) — PK: idDescuento
  - FKs: idTipoDescuento→tiposDescuentos
  - Columnas: idDescuento*, idTipoDescuento, procentaje, estado, fechaInicioVigencia, fechaFinVigencia
- **detallesListaProveedor** (5 cols) — PK: idDetalleListaProveedor
  - FKs: idDivisa→Divisas; idListaPreciosProveedor→ListasOrigen; idProductoSKU→ProductosSKU
  - Columnas: idDetalleListaProveedor*, idListaPreciosProveedor, idProductoSKU, precioCostoProvNeto, idDivisa
- **detallesListaPublico** (5 cols) — PK: idDetalleListaPublico
  - FKs: idDivisa→Divisas; idListaPreciosPublico→ListasOrigen; idProductoSKU→ProductosSKU
  - Columnas: idDetalleListaPublico*, idListaPreciosPublico, idProductoSKU, precioVentaBruto, idDivisa
- **productosDescuento** (2 cols) — PK: (sin PK)
  - FKs: idDescuento→descuentos; idProductoSKU→ProductosSKU
  - Columnas: idDescuento, idProductoSKU
- **tiposDescuentos** (2 cols) — PK: idTipoDescuento
  - Columnas: idTipoDescuento*, tipo
- **tiposPrecios** (2 cols) — PK: idOrigenTipo
  - Columnas: idOrigenTipo*, tipo

### 04_Ventas_Facturacion  (20 tablas)

- **DetallesFacturas** (8 cols) — PK: idDetalleFactura
  - FKs: idDetalleListaPrecio→detallesListaPublico; idDivisa→Divisas; idFactura→Facturas; idMetodoPago→MetodosDePago
  - Columnas: idDetalleFactura*, idFactura, idDetalleListaPrecio, cantidad, idMetodoPago, montoPago, idDivisa, observ
- **DetallesFacturasDescuentos** (6 cols) — PK: IdDetalleFacturaDescuento
  - FKs: idDescuento→descuentos; idDivisa→Divisas; idFactura→Facturas; idProductoSKU→ProductosSKU
  - Columnas: IdDetalleFacturaDescuento*, idFactura, idProductoSKU, monto, idDivisa, idDescuento
- **DetallesFacturasImpuestos** (4 cols) — PK: idDetalleImpuesto
  - FKs: idDetalleFactura→DetallesFacturas; idTipoImpuesto→TiposDeImpuestos
  - Columnas: idDetalleImpuesto*, idDetalleFactura, idTipoImpuesto, alicuota
- **DetallesVentaDescuentos** (6 cols) — PK: IdDetalleVentaDescuento
  - FKs: idDescuento→descuentos; idDivisa→Divisas; idFactura→Facturas; idProductoSKU→ProductosSKU
  - Columnas: IdDetalleVentaDescuento*, idFactura, idProductoSKU, cantidad, idDivisa, idDescuento
- **DetallesVentas** (9 cols) — PK: IdDetalleVenta
  - FKs: idDetalleListaPublico→detallesListaPublico; idDivisa→Divisas; idMetodoPago→MetodosDePago; idProductoSKU→ProductosSKU; idVenta→Ventas
  - Columnas: IdDetalleVenta*, idVenta, idProductoSKU, cantidad, idDetalleListaPublico, idMetodoPago, montoPago, observacion, idDivisa
- **DetallesVentasImpuestos** (4 cols) — PK: idDetalleImpuesto
  - FKs: idDetalleVenta→DetallesVentas; idTipoImpuesto→TiposDeImpuestos
  - Columnas: idDetalleImpuesto*, idDetalleVenta, idTipoImpuesto, alicuota
- **EstadosVentas** (2 cols) — PK: idEstadoVenta
  - Columnas: idEstadoVenta*, estadoVenta
- **Facturas** (10 cols) — PK: idFactura
  - FKs: idCondicionIVA→condicionesFrenteIVA; idEntidadCliente→Entidades; idEntidadSucursal→Entidades; idTipoFactura→TiposFacturas; idPtoVenta→PuntosDeVenta
  - Columnas: idFactura*, idTipoFactura, idPtoVenta, nroFactura, idEntidadCliente, idEntidadSucursal, fechaFactura, idCondicionIVA, CUIT_CUIL, conOOSS
- **HistorialesNotasComerciales** (4 cols) — PK: idHistorialesNC
  - FKs: idEstadoNota→estadosNota; idNota→NotasComerciales
  - Columnas: idHistorialesNC*, idNota, FechaActualiz, idEstadoNota
- **HistorialesVentas** (5 cols) — PK: idHistVenta
  - FKs: idEstadoVenta→EstadosVentas; idVenta→Ventas
  - Columnas: idHistVenta*, idVenta, obeservaciones, fechaActualiz, idEstadoVenta
- **MetodosDePago** (2 cols) — PK: idMetodoPago
  - Columnas: idMetodoPago*, tipo
- **MotivosNotas** (2 cols) — PK: (sin PK)
  - Columnas: idMotivoNota, motivo
- **NotasComerciales** (2 cols) — PK: (sin PK)
  - FKs: idTipoNota→TiposDeNota
  - Columnas: idNota, idTipoNota
- **TiposDeImpuestos** (2 cols) — PK: idTipoImpuesto
  - Columnas: idTipoImpuesto*, tipo
- **TiposDeNota** (2 cols) — PK: idTipoNota
  - Columnas: idTipoNota*, tipo
- **TiposFacturas** (2 cols) — PK: idTipoFactura
  - Columnas: idTipoFactura*, tipo
- **Ventas** (5 cols) — PK: IdVenta
  - FKs: idEntidadEmpleado→Entidades; idFactura→Facturas; idGestion→Pedidos
  - Columnas: IdVenta*, idGestion, idFactura, fechaVenta, idEntidadEmpleado
- **estadosNota** (2 cols) — PK: (sin PK)
  - Columnas: idEstadoNota, estado
- **notasCredito** (7 cols) — PK: (sin PK)
  - FKs: idDivisa→Divisas; idEntidadEmpleado→Entidades; idFactura→Facturas
  - Columnas: idNotaCredito, idFactura, fechaEmision, monto, idDivisa, idMotivoNota, idEntidadEmpleado
- **notasDebito** (7 cols) — PK: (sin PK)
  - FKs: idDivisa→Divisas; idEntidadEmpleado→Entidades; idFactura→Facturas
  - Columnas: idNotaDebito, idFactura, fechaEmision, monto, idDivisa, idMotivoNota, idEntidadEmpleado

### 05_Compras_Proveedores  (7 tablas)

- **DetallesOc** (7 cols) — PK: idDetOC
  - FKs: idCondicion→CondicionesComerciales; idOrdenCompra→OrdenesDeCompra; idProductoSKU→ProductosSKU; idDetalleListaProveedor→detallesListaProveedor
  - Columnas: idDetOC*, idOrdenCompra, idProductoSKU, idDetalleListaProveedor, cantidad, idCondicion, observacion
- **EstadosOC** (2 cols) — PK: idEstado
  - Columnas: idEstado*, estado
- **HistorialesOrdenesCom** (4 cols) — PK: idHistOC
  - FKs: idEstado→EstadosOC; idOC→OrdenesDeCompra
  - Columnas: idHistOC*, idOC, fechActualiz, idEstado
- **HistorialesProveedor** (4 cols) — PK: idHistorialProveedor
  - FKs: idEntidadProveedor→Entidades; idHistorialStock→HistorialesStock; idRemito→remitos
  - Columnas: idHistorialProveedor*, idHistorialStock, idEntidadProveedor, idRemito
- **MotivosOCCancel** (2 cols) — PK: (sin PK)
  - Columnas: idMotivoCanc, motivo
- **OrdenesDeCompra** (4 cols) — PK: idOrdenCompra
  - FKs: idEntidadProveedor→Entidades; idEntidadSucursal→Entidades
  - Columnas: idOrdenCompra*, idEntidadProveedor, idEntidadSucursal, fechaOC
- **TiposDePagoOC** (2 cols) — PK: idTipoPagoOC
  - Columnas: idTipoPagoOC*, tipo

### 06_Stock_Inventario  (10 tablas)

- **EstadosLotes** (2 cols) — PK: idEstado
  - Columnas: idEstado*, estado
- **HistorialesStock** (6 cols) — PK: idHistorialStock
  - FKs: idEntidadSucursal→Entidades; idLote→Lotes; idTipoOperacion→TiposOperaciones
  - Columnas: idHistorialStock*, idLote, idEntidadSucursal, cantidadAfectada, idTipoOperacion, fechaActualiz
- **Lotes** (9 cols) — PK: idLote
  - FKs: idProductoSKU→ProductosSKU; idRemito→remitos; idUnidadDeMedida→UnidadesDeMedida
  - Columnas: idLote*, idProductoSKU, nroLote, fechaFabricacion, fechaVencimiento, fechaIngreso, cantidadInicialProdSKU, idUnidadDeMedida, idRemito
- **LotesRechazados** (9 cols) — PK: (sin PK)
  - FKs: idProductoSKU→ProductosSKU; idRemito→remitos; idUnidadDeMedida→UnidadesDeMedida
  - Columnas: idLoteRechazado, idProductoSKU, nroLote, fechaFabricacion, fechaVencimiento, fechaIngreso, cantidadInicialProdSKU, idUnidadDeMedida, idRemito
- **ReglasStockPorSKU** (4 cols) — PK: idReglasStock
  - FKs: idProductoSKU→ProductosSKU
  - Columnas: idReglasStock*, idProductoSKU, stockMin, stockMax
- **StockRechazados** (5 cols) — PK: (sin PK)
  - FKs: idAlmacen→Almacenes; idEstado→EstadosLotes
  - Columnas: idStockRechazo, idLoteRechazado, idAlmacen, cantidad, idEstado
- **StocksLote** (6 cols) — PK: idStockLote
  - FKs: idAlmacen→Almacenes; idEstado→EstadosLotes; idLote→Lotes
  - Columnas: idStockLote*, idLote, idAlmacen, cantidadDisponible, cantidadEnEspera, idEstado
- **rechazosStock** (2 cols) — PK: idValidacionReIngreso, idStockRechazo
  - FKs: idStockRechazo→StockRechazados; idValidacionReIngreso→validacionesReIngreso
  - Columnas: idValidacionReIngreso*, idStockRechazo*
- **reingresosStock** (2 cols) — PK: (sin PK)
  - FKs: idStockLote→StocksLote; idValidacionReIngreso→validacionesReIngreso
  - Columnas: idValidacionReIngreso, idStockLote
- **validacionesReIngreso** (6 cols) — PK: idValidacionReIngreso
  - FKs: idEntidadEmpleado→Entidades; IdIngresoDevolucion→IngresosDevoluciones
  - Columnas: idValidacionReIngreso*, IdIngresoDevolucion, idEntidadEmpleado, fechaValidacion, aprobado, observ

### 07_Logistica_Envios  (13 tablas)

- **ClasesRemitos** (2 cols) — PK: idClaseRemito
  - Columnas: idClaseRemito*, clase
- **CopiasRemitos** (2 cols) — PK: idCopiaTipo
  - Columnas: idCopiaTipo*, copia
- **DetallesEnvios** (7 cols) — PK: idDetallesEnvios
  - FKs: idEnvio→Envios; idUnidadMedidaPeso→UnidadesPesos
  - Columnas: idDetallesEnvios*, idEnvio, nroBulto, cantidadBultos, esFragil, peso, idUnidadMedidaPeso
- **Envios** (7 cols) — PK: (sin PK)
  - FKs: idEntidadDestinatario→Entidades; idEntidadEmpresaLog→LogisticaEmpresas; idGestion→Gestiones; idMotivoEnvio→MotivosEnvios
  - Columnas: idEnvio, idGestion, idMotivoEnvio, fechaSolicitud, idEntidadDestinatario, codigoSeguimiento, idEntidadEmpresaLog
- **EstadosEnvios** (2 cols) — PK: idEstadoEnvio
  - Columnas: idEstadoEnvio*, estadoEnvio
- **HistorialesEnvios** (4 cols) — PK: idHistorialEnvio
  - FKs: idEnvio→Envios; idEstadoEnvio→EstadosEnvios
  - Columnas: idHistorialEnvio*, idEnvio, fechaActualiz, idEstadoEnvio
- **LogisticaEmpresas** (4 cols) — PK: idEntidadEmpresaLog
  - FKs: idEntidadEmpresaLog→Entidades
  - Columnas: idEntidadEmpresaLog*, CUIT, estado, razonSocial
- **MotivosEnvios** (2 cols) — PK: idMotivoEnvio
  - Columnas: idMotivoEnvio*, motivo
- **MotivosRemitosDevoluciones** (2 cols) — PK: (sin PK)
  - Columnas: idMotivoDev, motivo
- **RemitosCopias** (2 cols) — PK: idRemito, idCopiaTipo
  - FKs: idCopiaTipo→CopiasRemitos; idRemito→remitos
  - Columnas: idRemito*, idCopiaTipo*
- **TiposRemitos** (2 cols) — PK: idTipoRemito
  - Columnas: idTipoRemito*, tipo
- **detallesRemito** (5 cols) — PK: idDetalleRemito
  - FKs: idProductoSKU→ProductosSKU; idRemito→remitos
  - Columnas: idDetalleRemito*, idRemito, idProductoSKU, cantidad, observacion
- **remitos** (12 cols) — PK: idRemito
  - FKs: idClaseRemito→ClasesRemitos; idCondicionIVA→condicionesFrenteIVA; idEntidadProveedor→Entidades; idEntidadSucursal→Entidades; idOrdenCompra→OrdenesDeCompra; idTipoRemito→TiposRemitos
  - Columnas: idRemito*, idTipoRemito, idClaseRemito, ptoEmision, nroRemito, idEntidadProveedor, idEntidadSucursal, fechaEmision, fechaVencimiento, idCondicionIVA, leyenda, idOrdenCompra

### 08_Devoluciones_Cancelaciones_Reembolsos  (21 tablas)

- **Cancelaciones** (3 cols) — PK: idCancelacion
  - FKs: idCancelacion→Gestiones; idMotivoCancel→MotivosCancelaciones
  - Columnas: idCancelacion*, fechaSolicitud, idMotivoCancel
- **DetalleIngresosDevolucion** (6 cols) — PK: IdDetalleIngresoDev
  - FKs: IdIngresoDevolucion→IngresosDevoluciones; idLote→Lotes; IdProductoSKU→ProductosSKU
  - Columnas: IdDetalleIngresoDev*, IdIngresoDevolucion, idLote, IdProductoSKU, cantidad, observ
- **DetallesCancelaciones** (6 cols) — PK: idDetCancelac
  - FKs: idHistOC→HistorialesOrdenesCom; idMotivo→MotivosOCCancel
  - Columnas: idDetCancelac*, idHistOC, idMotivo, observ, valorCancelado, cantidadCancelada
- **DetallesDevolucionVenta** (6 cols) — PK: idDetalleDevolucion
  - FKs: idDetalleListaPublico→detallesListaPublico; idDevolucion→DevolucionesSolicitadas; idProductoSKU→ProductosSKU
  - Columnas: idDetalleDevolucion*, idDevolucion, idProductoSKU, idDetalleListaPublico, cantidadProductoSKU, observaciones
- **DetallesDevoluciones** (7 cols) — PK: idDetDevolucion
  - FKs: idMotivo→MotivosRemitosDevoluciones; idProductoSKU→ProductosSKU; idProductoDevuelto→SolicitudesDevoluciones
  - Columnas: idDetDevolucion*, idProductoDevuelto, idMotivo, observ, valorInsDevuelto, cantidadInsDevuelto, idProductoSKU
- **DetallesReembolsos** (7 cols) — PK: (sin PK)
  - FKs: idDivisa→Divisas; idProductoSKU→ProductosSKU; idReembolsoRealizado→ReembolsosRealizados
  - Columnas: idDetalleReembolso, idReembolsoRealizado, idMetodoReembolso, idProductoSKU, cantidadProductoSKU, precioVenta, idDivisa
- **DevolucionesRealizadas** (5 cols) — PK: (sin PK)
  - FKs: idEntidadCliente→Entidades
  - Columnas: idDevolucionRealizada, idDevolucion, idEntidadCliente, fechaDevolucion, idNotaCredito
- **DevolucionesSolicitadas** (4 cols) — PK: (sin PK)
  - FKs: idDevolucion→Gestiones; idVenta→Ventas
  - Columnas: idDevolucion, idVenta, fechaSolicitud, idMotivoDevolucion
- **HistorialIngresosDevoluciones** (5 cols) — PK: IdHistoriaIngresolDev
  - FKs: idEstadoIngresoDevol→EstadosGestiones; IdIngresoDevolucion→IngresosDevoluciones
  - Columnas: IdHistoriaIngresolDev*, IdIngresoDevolucion, observ, fechaActualiz, idEstadoIngresoDevol
- **HistorialesCancelaciones** (4 cols) — PK: idHistorialCancelacion
  - FKs: idCancelacion→Cancelaciones; idEstadoGestion→EstadosGestiones
  - Columnas: idHistorialCancelacion*, idCancelacion, fechaActualiz, idEstadoGestion
- **HistorialesDevoluciones** (4 cols) — PK: idHistDev
  - FKs: idEstado→EstadosGestiones; idProductoDevuelto→SolicitudesDevoluciones
  - Columnas: idHistDev*, idProductoDevuelto, idEstado, fechaActualiz
- **HistorialesDevolucionesVentas** (4 cols) — PK: idHistorialDevolucion
  - FKs: idEstadoGestion→EstadosGestiones; idGestion→Gestiones
  - Columnas: idHistorialDevolucion*, idGestion, fechaActualiz, idEstadoGestion
- **HistorialesReembolsos** (4 cols) — PK: idHistorialReembolso
  - FKs: idEstadoGestion→EstadosGestiones; idReembolso→ReembolsosSolicitados
  - Columnas: idHistorialReembolso*, idReembolso, fechaActualiz, idEstadoGestion
- **IngresosDevoluciones** (4 cols) — PK: IdIngresoDevolucion
  - FKs: IdEntidadEmpleado→Entidades; idGestion→Gestiones
  - Columnas: IdIngresoDevolucion*, IdEntidadEmpleado, fechaIngreso, idGestion
- **MetodosReembolsos** (2 cols) — PK: (sin PK)
  - Columnas: idMetodoReembolso, metodo
- **MotivosCancelaciones** (2 cols) — PK: (sin PK)
  - Columnas: idMotivoCancel, descripcion
- **MotivosDevoluciones** (2 cols) — PK: (sin PK)
  - Columnas: idMotivoDev, motivo
- **ReembolsosRealizados** (5 cols) — PK: idReembolsoRealizado
  - FKs: idEntidadCliente→Entidades; idNotaCredito→NotasComerciales; idReembolso→ReembolsosSolicitados
  - Columnas: idReembolsoRealizado*, idReembolso, idEntidadCliente, fechaReembolso, idNotaCredito
- **ReembolsosSolicitados** (4 cols) — PK: idReembolso
  - FKs: idMotivoReembolso→motivosReembolsos; idReembolso→Gestiones; idVenta→Ventas
  - Columnas: idReembolso*, idVenta, fechaSolicitud, idMotivoReembolso
- **SolicitudesDevoluciones** (3 cols) — PK: idProductoDevuelto
  - FKs: idRemito→remitos
  - Columnas: idProductoDevuelto*, fechaSolicitud, idRemito
- **motivosReembolsos** (2 cols) — PK: (sin PK)
  - Columnas: idMotivoReembolso, motivoReembolso

### 09_Pedidos_Gestion  (12 tablas)

- **Autorizaciones** (5 cols) — PK: idAutorizacion
  - FKs: idEntidadEmpleado→Entidades
  - Columnas: idAutorizacion*, fechaRealizada, observ, idEntidadEmpleado, autorizado
- **AutorizacionesPorGestiones** (2 cols) — PK: idAutorizacion, idGestion
  - FKs: idAutorizacion→Autorizaciones; idGestion→Gestiones
  - Columnas: idAutorizacion*, idGestion*
- **CanalesDeIngreso** (2 cols) — PK: idCanalDeIngreso
  - Columnas: idCanalDeIngreso*, canalIngreo
- **DetallesDePedidos** (9 cols) — PK: idDetallePedido
  - FKs: idDetalleListaPublico→detallesListaPublico; idDivisa→Divisas; idMetodoPago→MetodosDePago; idPedido→Pedidos; idProductoSKU→ProductosSKU
  - Columnas: idDetallePedido*, idPedido, idProductoSKU, cantidad, idDetalleListaPublico, idMetodoPago, montoPago, observ, idDivisa
- **EstadosGestiones** (2 cols) — PK: (sin PK)
  - Columnas: idEstadoGestion, estado
- **EstadosPedidos** (2 cols) — PK: idEstadoPedido
  - Columnas: idEstadoPedido*, estadoPedido
- **Gestiones** (2 cols) — PK: idGestion
  - FKs: idGestionTipo→GestionesTipo
  - Columnas: idGestion*, idGestionTipo
- **GestionesTipo** (2 cols) — PK: idGestionTipo
  - Columnas: idGestionTipo*, gestion
- **HistorialesPedidos** (5 cols) — PK: idHistPedido
  - FKs: idEstadoPedido→EstadosPedidos; idPedido→Pedidos
  - Columnas: idHistPedido*, idPedido, fechaActualiz, idEstadoPedido, observaciones
- **Motivos** (2 cols) — PK: idMotivo
  - Columnas: idMotivo*, motivo
- **Pedidos** (6 cols) — PK: idPedido
  - FKs: idCanalDeIngreso→CanalesDeIngreso; idEntidadCliente→Entidades; idEntidadSucursal→Entidades; idPedido→Gestiones
  - Columnas: idPedido*, idEntidadCliente, fechaPedido, idEntidadSucursal, requiereEnvio, idCanalDeIngreso
- **TiposOperaciones** (2 cols) — PK: idTipoOperacion
  - Columnas: idTipoOperacion*, tipo

### 10_Obra_Social_Afiliados  (9 tablas)

- **Afiliados** (4 cols) — PK: idAfiliado
  - FKs: idEntidadCliente→Entidades; idObraSocial→obrasSociales
  - Columnas: idAfiliado*, idObraSocial, idEntidadCliente, nroAfiliado
- **DetallesFacturasOOSS** (6 cols) — PK: IdDetalleFacturaOOSS
  - FKs: idFacturaOOSS→FacturasOOSS; idProductoObraSocial→DetallesPreciosProdOOSS; idDivisa→Divisas
  - Columnas: IdDetalleFacturaOOSS*, idFacturaOOSS, idProductoObraSocial, monto, observ, idDivisa
- **DetallesPreciosProdOOSS** (5 cols) — PK: idProductoObraSocial
  - FKs: idListaPreciosDescuento→ListaPreciosDescuento; idPlanObraSocial→planesObraSocial; idDetalleListaPublico→detallesListaPublico
  - Columnas: idProductoObraSocial*, idListaPreciosDescuento, porcentajeCobertura, idPlanObraSocial, idDetalleListaPublico
- **DetallesVentasOOSS** (5 cols) — PK: IdDetalleVentaOOSS
  - FKs: idProductoObraSocial→ListaPreciosDescuento; idProductoObraSocial→DetallesPreciosProdOOSS; idVentaOOSS→VentasOOSS
  - Columnas: IdDetalleVentaOOSS*, idVentaOOSS, idProductoObraSocial, cantidad, observ
- **FacturasOOSS** (5 cols) — PK: IdFacturaOOSS
  - FKs: idAfiliado→Afiliados; idFactura→Facturas; idReceta→RecetasMedicas
  - Columnas: IdFacturaOOSS*, idFactura, idAfiliado, codigoAutorizacion, idReceta
- **RecetasMedicas** (10 cols) — PK: idReceta
  - FKs: idEntidadMedico→Entidades; idEntidadCliente→Entidades; idEntidadCentroMedico→Entidades; idFormaGalenica→FormasGalenicas; idObraSocial→obrasSociales; idPrincipioActivo→PrincipiosActivos
  - Columnas: idReceta*, idEntidadMedico, idEntidadCliente, idObraSocial, idEntidadCentroMedico, dxTLibre, rpTLibre, idPrincipioActivo, cantidadFormaGalenica, idFormaGalenica
- **VentasOOSS** (5 cols) — PK: IdVentaOSS
  - FKs: idAfiliado→Afiliados; idReceta→RecetasMedicas; idVenta→Ventas
  - Columnas: IdVentaOSS*, idVenta, idAfiliado, codigoAutorizacion, idReceta
- **obrasSociales** (4 cols) — PK: idObraSocial
  - Columnas: idObraSocial*, cuitObraSocial, nomObraSocial, fechaAlta
- **planesObraSocial** (3 cols) — PK: idPlanObraSocial
  - FKs: idObraSocial→obrasSociales
  - Columnas: idPlanObraSocial*, idObraSocial, nomPlan

### 11_Reportes  (4 tablas)

- **ReportesAfiliados** (3 cols) — PK: idReporteAfiliado
  - FKs: idObraSocial→obrasSociales
  - Columnas: idReporteAfiliado*, fechaCreacion, idObraSocial
- **ReportesFacturacion** (3 cols) — PK: idReporteFactura
  - FKs: idEntidadCliente→Entidades
  - Columnas: idReporteFactura*, fechaCreacion, idEntidadCliente
- **detallesReporteAfiliados** (11 cols) — PK: (sin PK)
  - FKs: idAfiliado→Afiliados; idDescuento→descuentos; idDivisa→Divisas; idProductoSKU→ProductosSKU; idReceta→RecetasMedicas; idReporteAfiliado→ReportesAfiliados; idVenta→Ventas
  - Columnas: idDetRepotAfiliado, idProductoSKU, observacion, idAfiliado, idReporteAfiliado, cantidadProdSKU, idDescuento, montoReintegro, idReceta, idVenta, idDivisa
- **detallesReporteFacturacion** (8 cols) — PK: (sin PK)
  - FKs: idDivisa→Divisas; idFactura→Facturas; idProductoSKU→ProductosSKU; idReporteFactura→ReportesFacturacion
  - Columnas: idDetRepotFactura, idReporteFactura, idFactura, idProductoSKU, precioVentaNeto, observacion, cantidadProdSKU, idDivisa
