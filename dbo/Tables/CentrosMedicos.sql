CREATE TABLE [dbo].[CentrosMedicos] (
    [idCentroMedico]  INT           NOT NULL,
    [nomCentroMedico] VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__CentrosM__2528A821E3AB4751] PRIMARY KEY CLUSTERED ([idCentroMedico] ASC),
    CONSTRAINT [FK__CentrosMe__idCen__7CD98669] FOREIGN KEY ([idCentroMedico]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [UQ_nomCentroMed] UNIQUE NONCLUSTERED ([nomCentroMedico] ASC)
);


GO

