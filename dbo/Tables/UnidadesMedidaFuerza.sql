CREATE TABLE [dbo].[UnidadesMedidaFuerza] (
    [idUnidadFuerza] INT           IDENTITY (1, 1) NOT NULL,
    [unidadDeMedida] VARCHAR (120) NOT NULL,
    [simbolo]        VARCHAR (7)   NOT NULL,
    CONSTRAINT [PK__Unidades__52914E60A7BA808F] PRIMARY KEY CLUSTERED ([idUnidadFuerza] ASC),
    CONSTRAINT [UQ_simboloMF] UNIQUE NONCLUSTERED ([simbolo] ASC),
    CONSTRAINT [UQ_unidadDeMedida] UNIQUE NONCLUSTERED ([unidadDeMedida] ASC)
);


GO

