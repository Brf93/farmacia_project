CREATE TABLE [dbo].[Medicos] (
    [idMedico]     INT           NOT NULL,
    [nomMedico]    VARCHAR (120) NOT NULL,
    [apeMedico]    VARCHAR (120) NOT NULL,
    [matriculaNro] VARCHAR (50)  NOT NULL,
    [especialidad] VARCHAR (50)  NOT NULL,
    [idTipoFiscal] INT           NOT NULL,
    [nroFiscal]    VARCHAR (20)  NOT NULL,
    [fechaAlta]    DATETIME      NOT NULL,
    [estado]       BIT           NOT NULL,
    CONSTRAINT [PK__Medicos__4E03DEBA256C888E] PRIMARY KEY CLUSTERED ([idMedico] ASC),
    CONSTRAINT [FK__Medicos__idMedic__68687968] FOREIGN KEY ([idMedico]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Medicos__idTipoF__6B44E613] FOREIGN KEY ([idTipoFiscal]) REFERENCES [dbo].[TiposIdFiscal] ([idTipoIdFiscal]),
    CONSTRAINT [UQ_MatNro] UNIQUE NONCLUSTERED ([matriculaNro] ASC),
    CONSTRAINT [UQ_nroFiscalMed] UNIQUE NONCLUSTERED ([nroFiscal] ASC)
);


GO

