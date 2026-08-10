CREATE TABLE [dbo].[Envios] (
    [idEnvio]               INT          NOT NULL,
    [idGestion]             INT          NOT NULL,
    [idMotivoEnvio]         INT          NOT NULL,
    [fechaSolicitud]        DATETIME     NULL,
    [idEntidadDestinatario] INT          NOT NULL,
    [codigoSeguimiento]     VARCHAR (50) NULL,
    [idEntidadEmpresaLog]   INT          NOT NULL,
    PRIMARY KEY CLUSTERED ([idEnvio] ASC),
    CONSTRAINT [FK__Envios__idEntida__5772F790] FOREIGN KEY ([idEntidadDestinatario]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Envios__idEntida__58671BC9] FOREIGN KEY ([idEntidadEmpresaLog]) REFERENCES [dbo].[LogisticaEmpresas] ([idEntidadEmpresaLog]),
    CONSTRAINT [FK__Envios__idGestio__567ED357] FOREIGN KEY ([idGestion]) REFERENCES [dbo].[Gestiones] ([idGestion]),
    CONSTRAINT [FK__Envios__idMotivo__3335971A] FOREIGN KEY ([idMotivoEnvio]) REFERENCES [dbo].[MotivosEnvios] ([idMotivoEnvio])
);


GO

