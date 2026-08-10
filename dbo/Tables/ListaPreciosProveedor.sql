CREATE TABLE [dbo].[ListaPreciosProveedor] (
    [idListaPreciosProveedor] INT      NOT NULL,
    -- Sin este vinculo, buscar el precio de costo por (idProductoSKU, fecha) es ambiguo:
    -- dos proveedores pueden tener listas vigentes a la vez para el mismo SKU y no habia
    -- forma de saber cual corresponde.
    [idEntidadProveedor]      INT      NOT NULL,
    [fechaInicioVigencia]     DATETIME NOT NULL,
    [fechaFinVigencia]        DATETIME NOT NULL,
    [estado]                  BIT      NOT NULL,
    CONSTRAINT [PK__ListaPre__088431B0F8FB89B1] PRIMARY KEY CLUSTERED ([idListaPreciosProveedor] ASC),
    CONSTRAINT [CK_VigenciaListaProveedor] CHECK ([fechaFinVigencia]>[fechaInicioVigencia]),
    CONSTRAINT [FK__ListaPrec__idLis__0539C240] FOREIGN KEY ([idListaPreciosProveedor]) REFERENCES [dbo].[ListasOrigen] ([idListaOrigen]),
    CONSTRAINT [FK_ListaPreciosProveedor_Entidades] FOREIGN KEY ([idEntidadProveedor]) REFERENCES [dbo].[Entidades] ([idEntidad])
);
GO

-- Acelera la busqueda temporal de precio por proveedor + vigencia.
CREATE NONCLUSTERED INDEX [IX_ListaPreciosProveedor_Prov_Vigencia]
    ON [dbo].[ListaPreciosProveedor]([idEntidadProveedor] ASC, [fechaInicioVigencia] ASC, [fechaFinVigencia] ASC);


GO

