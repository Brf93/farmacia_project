CREATE TABLE [dbo].[detallesListaProveedor] (
    [idDetalleListaProveedor] INT             IDENTITY (1, 1) NOT NULL,
    [idListaPreciosProveedor] INT             NOT NULL,
    [idProductoSKU]           INT             NOT NULL,
    [precioCostoProvNeto]     DECIMAL (18, 2) NOT NULL,
    [idDivisa]                INT             NOT NULL,
    CONSTRAINT [PK__detalles__55C585BC546BE129] PRIMARY KEY CLUSTERED ([idDetalleListaProveedor] ASC),
    CONSTRAINT [CK_precioCostoProvNeto] CHECK ([precioCostoProvNeto]>(0)),
    CONSTRAINT [FK__detallesL__idDiv__08162EEB] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__detallesL__idLis__062DE679] FOREIGN KEY ([idListaPreciosProveedor]) REFERENCES [dbo].[ListasOrigen] ([idListaOrigen]),
    CONSTRAINT [FK__detallesL__idPro__07220AB2] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

