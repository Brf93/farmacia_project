CREATE TABLE [dbo].[detallesRemito] (
    [idDetalleRemito] INT           NOT NULL,
    [idRemito]        INT           NOT NULL,
    [idProductoSKU]   INT           NOT NULL,
    [cantidad]        INT           NOT NULL,
    [observacion]     VARCHAR (400) NULL,
    CONSTRAINT [PK__detalles__56124FE08922EDA9] PRIMARY KEY CLUSTERED ([idDetalleRemito] ASC),
    CONSTRAINT [CK_cantidadDetalleRemito] CHECK ([cantidad]>(0)),
    CONSTRAINT [FK__detallesR__idPro__4CC05EF3] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__detallesR__idRem__4BCC3ABA] FOREIGN KEY ([idRemito]) REFERENCES [dbo].[remitos] ([idRemito])
);


GO

