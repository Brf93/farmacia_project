CREATE TABLE [dbo].[CategoriasAtributo] (
    [idCategoria] INT NOT NULL,
    [idAtributo]  INT NOT NULL,
    [obligatorio] BIT NOT NULL,
    CONSTRAINT [PK__Categori__8A3D240C7A1537E6] PRIMARY KEY CLUSTERED ([idCategoria] ASC, [idAtributo] ASC),
    CONSTRAINT [FK__Categoria__idAtr__1C5231C2] FOREIGN KEY ([idAtributo]) REFERENCES [dbo].[Atributos] ([idAtributo]),
    CONSTRAINT [FK__Categoria__idCat__1B5E0D89] FOREIGN KEY ([idCategoria]) REFERENCES [dbo].[Categorias] ([idCategoria])
);


GO

