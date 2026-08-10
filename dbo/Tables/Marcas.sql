CREATE TABLE [dbo].[Marcas] (
    [idMarca] INT           IDENTITY (1, 1) NOT NULL,
    [marca]   VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__Marcas__7033181232DE8915] PRIMARY KEY CLUSTERED ([idMarca] ASC),
    CONSTRAINT [UQ_Marca] UNIQUE NONCLUSTERED ([marca] ASC)
);


GO

