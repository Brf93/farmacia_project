CREATE TABLE [dbo].[UnidadesDeMedida] (
    [idUnidadDeMedida] INT          IDENTITY (1, 1) NOT NULL,
    [simbolo]          VARCHAR (10) NOT NULL,
    [unidad]           NCHAR (10)   NOT NULL,
    CONSTRAINT [PK__Unidades__AB0AE3EC10EFC0D9] PRIMARY KEY CLUSTERED ([idUnidadDeMedida] ASC),
    CONSTRAINT [UQ_simboloUDM] UNIQUE NONCLUSTERED ([simbolo] ASC),
    CONSTRAINT [UQ_UnidadesDeMedidaUQ] UNIQUE NONCLUSTERED ([unidad] ASC)
);


GO

