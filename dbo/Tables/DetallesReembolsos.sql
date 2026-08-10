CREATE TABLE [dbo].[DetallesReembolsos] (
    [idDetalleReembolso]   INT             NOT NULL,
    [idReembolsoRealizado] INT             NOT NULL,
    [idMetodoReembolso]    INT             NOT NULL,
    [idProductoSKU]        INT             NOT NULL,
    [cantidadProductoSKU]  INT             NULL,
    [precioVenta]          DECIMAL (18, 2) NULL,
    [idDivisa]             INT             NOT NULL,
    PRIMARY KEY CLUSTERED ([idDetalleReembolso] ASC),
    CONSTRAINT [CK_cantidadProdSKUReemb] CHECK ([cantidadProductoSKU]>(0)),
    CONSTRAINT [CK_precioVentaReemb] CHECK ([precioVenta]>(0)),
    FOREIGN KEY ([idMetodoReembolso]) REFERENCES [dbo].[MetodosReembolsos] ([idMetodoReembolso]),
    CONSTRAINT [FK__DetallesR__idDiv__5E1FF51F] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__DetallesR__idPro__60FC61CA] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__DetallesR__idRee__60083D91] FOREIGN KEY ([idReembolsoRealizado]) REFERENCES [dbo].[ReembolsosRealizados] ([idReembolsoRealizado])
);


GO

