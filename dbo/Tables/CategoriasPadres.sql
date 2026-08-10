CREATE TABLE [dbo].[CategoriasPadres] (
    [idCategoria]      INT NOT NULL,
    [idPadreCategoria] INT NOT NULL,
    CONSTRAINT [pk_idCategoriaPadre] PRIMARY KEY CLUSTERED ([idPadreCategoria] ASC, [idCategoria] ASC),
    CONSTRAINT [CK_Categorias_NoAutoPadre] CHECK ([idCategoria]<>[idPadreCategoria]),
    CONSTRAINT [fk_IdCategoria] FOREIGN KEY ([idCategoria]) REFERENCES [dbo].[Categorias] ([idCategoria]),
    CONSTRAINT [fk_IdPadreCategoria] FOREIGN KEY ([idPadreCategoria]) REFERENCES [dbo].[Categorias] ([idCategoria])
);


GO

CREATE NONCLUSTERED INDEX [IX_CategoriasPadres_Hijo]
    ON [dbo].[CategoriasPadres]([idCategoria] ASC, [idPadreCategoria] ASC);


GO

