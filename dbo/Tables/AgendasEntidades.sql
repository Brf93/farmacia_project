CREATE TABLE [dbo].[AgendasEntidades] (
    [idAgendaEntidad] INT IDENTITY (1, 1) NOT NULL,
    [idEntidad]       INT NOT NULL,
    [idTipoContacto]  INT NOT NULL,
    [idAgenda]        INT NOT NULL,
    CONSTRAINT [PK__AgendasE__118FB691D9B38CF6] PRIMARY KEY CLUSTERED ([idAgendaEntidad] ASC),
    CONSTRAINT [FK__AgendasEn__idAge__2E70E1FD] FOREIGN KEY ([idAgenda]) REFERENCES [dbo].[Agenda] ([idAgenda]),
    CONSTRAINT [FK__AgendasEn__idEnt__2D7CBDC4] FOREIGN KEY ([idEntidad]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__AgendasEn__idTip__2C88998B] FOREIGN KEY ([idTipoContacto]) REFERENCES [dbo].[TiposDeContacto] ([idTipoContacto]),
    CONSTRAINT [UQ_AE] UNIQUE NONCLUSTERED ([idEntidad] ASC, [idAgenda] ASC)
);


GO

CREATE NONCLUSTERED INDEX [IX_AgendasEntidades_idEntidad_idAgenda]
    ON [dbo].[AgendasEntidades]([idEntidad] ASC, [idAgenda] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_AgendasEntidades_idAgenda]
    ON [dbo].[AgendasEntidades]([idAgenda] ASC);


GO

