CREATE TABLE [dbo].[UnidadesDensidad] (
    [idUnidadDensidad] INT           IDENTITY (1, 1) NOT NULL,
    [unidad]           VARCHAR (120) NOT NULL,
    [simbolo]          VARCHAR (7)   NOT NULL,
    CONSTRAINT [PK__Unidades__1F6F0C40AC874773] PRIMARY KEY CLUSTERED ([idUnidadDensidad] ASC),
    CONSTRAINT [UQ_simboloUD] UNIQUE NONCLUSTERED ([simbolo] ASC),
    CONSTRAINT [UQ_unidDens] UNIQUE NONCLUSTERED ([unidad] ASC)
);


GO

