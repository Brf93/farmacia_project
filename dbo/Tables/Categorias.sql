CREATE TABLE [dbo].[Categorias] (
    [idCategoria] INT           IDENTITY (1, 1) NOT NULL,
    [categoria]   VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__Categori__8A3D240C6E79B304] PRIMARY KEY CLUSTERED ([idCategoria] ASC),
    CONSTRAINT [UQ_Categorias] UNIQUE NONCLUSTERED ([categoria] ASC)
);


GO

