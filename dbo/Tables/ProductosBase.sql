CREATE TABLE [dbo].[ProductosBase] (
    [idProductoBase] INT      IDENTITY (1, 1) NOT NULL,
    [idMarca]        INT      NOT NULL,
    [idCategoria]    INT      NOT NULL,
    [fechaAlta]      DATETIME NOT NULL,
    [productoActivo] BIT      NOT NULL,
    CONSTRAINT [PK__Producto__D63EA9CB38AEB277] PRIMARY KEY CLUSTERED ([idProductoBase] ASC),
    CONSTRAINT [FK__Productos__idCat__573DED66] FOREIGN KEY ([idCategoria]) REFERENCES [dbo].[Categorias] ([idCategoria]),
    CONSTRAINT [FK__Productos__idMar__5649C92D] FOREIGN KEY ([idMarca]) REFERENCES [dbo].[Marcas] ([idMarca])
);


GO

