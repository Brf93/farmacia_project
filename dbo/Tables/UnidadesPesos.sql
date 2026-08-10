CREATE TABLE [dbo].[UnidadesPesos] (
    [idUnidadMedidaPeso] INT           IDENTITY (1, 1) NOT NULL,
    [unidad]             VARCHAR (120) NOT NULL,
    [simbolo]            VARCHAR (10)  NOT NULL,
    CONSTRAINT [PK__Unidades__624862185AEEB300] PRIMARY KEY CLUSTERED ([idUnidadMedidaPeso] ASC),
    CONSTRAINT [uq_simboloPeso] UNIQUE NONCLUSTERED ([simbolo] ASC),
    CONSTRAINT [UQ_unidadPeso] UNIQUE NONCLUSTERED ([unidad] ASC)
);


GO

