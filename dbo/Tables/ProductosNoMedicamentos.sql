CREATE TABLE [dbo].[ProductosNoMedicamentos] (
    [idProductoBase] INT      NOT NULL,
    [idCategoria]    INT      NOT NULL,
    [fechaAlta]      DATETIME NULL,
    [productoActivo] BIT      NULL,
    [requiereFrio]   BIT      NULL,
    PRIMARY KEY CLUSTERED ([idProductoBase] ASC),
    CONSTRAINT [FK__Productos__idCat__592635D8] FOREIGN KEY ([idCategoria]) REFERENCES [dbo].[Categorias] ([idCategoria]),
    CONSTRAINT [FK__Productos__idPro__5832119F] FOREIGN KEY ([idProductoBase]) REFERENCES [dbo].[ProductosBase] ([idProductoBase])
);


GO

