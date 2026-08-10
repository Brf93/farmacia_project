CREATE TABLE [dbo].[EntidadesDestinatarios] (
    [idEntidadDestinatario] INT           NOT NULL,
    [nomDestinatario]       VARCHAR (120) NULL,
    [apeDestinatario]       VARCHAR (120) NULL,
    [idTipoIdFiscal]        INT           NOT NULL,
    [nroFiscal]             VARCHAR (20)  NULL,
    PRIMARY KEY CLUSTERED ([idEntidadDestinatario] ASC),
    CONSTRAINT [FK__Entidades__idEnt__7FB5F314] FOREIGN KEY ([idEntidadDestinatario]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Entidades__idTip__084B3915] FOREIGN KEY ([idTipoIdFiscal]) REFERENCES [dbo].[TiposIdFiscal] ([idTipoIdFiscal])
);


GO

