CREATE TABLE [dbo].[detallesListaPublico] (
    [idDetalleListaPublico] INT             IDENTITY (1, 1) NOT NULL,
    [idListaPreciosPublico] INT             NOT NULL,
    [idProductoSKU]         INT             NOT NULL,
    [precioVentaBruto]      DECIMAL (18, 2) NOT NULL,
    [idDivisa]              INT             NOT NULL,
    CONSTRAINT [PK__detalles__44E86A1B210008AC] PRIMARY KEY CLUSTERED ([idDetalleListaPublico] ASC),
    CONSTRAINT [CK_precioVentaBruto] CHECK ([precioVentaBruto]>(0)),
    CONSTRAINT [FK__detallesL__idDiv__16644E42] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__detallesL__idLis__147C05D0] FOREIGN KEY ([idListaPreciosPublico]) REFERENCES [dbo].[ListasOrigen] ([idListaOrigen]),
    CONSTRAINT [FK__detallesL__idPro__15702A09] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

