CREATE TABLE [dbo].[DetallesPreciosProdOOSS] (
    [idProductoObraSocial]    INT            IDENTITY (1, 1) NOT NULL,
    [idListaPreciosDescuento] INT            NOT NULL,
    [porcentajeCobertura]     DECIMAL (5, 2) NOT NULL,
    [idPlanObraSocial]        INT            NOT NULL,
    [idDetalleListaPublico]   INT            NOT NULL,
    CONSTRAINT [PK__Detalles__276B9712866C5EBA] PRIMARY KEY CLUSTERED ([idProductoObraSocial] ASC),
    CONSTRAINT [CK_porcentajeCoberturaOOSS] CHECK ([porcentajeCobertura]>=(0) AND [porcentajeCobertura]<=(100)),
    CONSTRAINT [FK__DetallesP__idLis__1C1D2798] FOREIGN KEY ([idListaPreciosDescuento]) REFERENCES [dbo].[ListaPreciosDescuento] ([idListaPreciosDescuento]),
    CONSTRAINT [FK__DetallesP__idPla__2E3BD7D3] FOREIGN KEY ([idPlanObraSocial]) REFERENCES [dbo].[planesObraSocial] ([idPlanObraSocial]),
    CONSTRAINT [fk_DetalleListaPublico] FOREIGN KEY ([idDetalleListaPublico]) REFERENCES [dbo].[detallesListaPublico] ([idDetalleListaPublico])
);


GO

