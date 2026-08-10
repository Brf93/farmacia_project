CREATE TABLE [dbo].[UnidadesMedidaContenido] (
    [idUnidadContenido] INT           IDENTITY (1, 1) NOT NULL,
    [unidadMedida]      VARCHAR (120) NOT NULL,
    [simbolo]           VARCHAR (10)  NOT NULL,
    CONSTRAINT [PK__Unidades__E59E5D31A40E1108] PRIMARY KEY CLUSTERED ([idUnidadContenido] ASC),
    CONSTRAINT [UQ_simboloMC] UNIQUE NONCLUSTERED ([simbolo] ASC),
    CONSTRAINT [UQ_UniMedidaCont] UNIQUE NONCLUSTERED ([unidadMedida] ASC)
);


GO

