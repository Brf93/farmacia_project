CREATE TABLE [dbo].[Cancelaciones] (
    [idCancelacion]  INT      NOT NULL,
    [fechaSolicitud] DATETIME NOT NULL,
    [idMotivoCancel] INT      NOT NULL,
    CONSTRAINT [PK__Cancelac__43AFFBEB6595C075] PRIMARY KEY CLUSTERED ([idCancelacion] ASC),
    CONSTRAINT [FK__Cancelaci__idCan__689D8392] FOREIGN KEY ([idCancelacion]) REFERENCES [dbo].[Gestiones] ([idGestion]),
    CONSTRAINT [FK__Cancelaci__idMot__1A69E950] FOREIGN KEY ([idMotivoCancel]) REFERENCES [dbo].[MotivosCancelaciones] ([idMotivoCancel])
);


GO

