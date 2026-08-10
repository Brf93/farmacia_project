CREATE TABLE [dbo].[AgendasTelefonos] (
    [idAgendaTel] INT          NOT NULL,
    [telefono]    VARCHAR (30) NULL,
    PRIMARY KEY CLUSTERED ([idAgendaTel] ASC),
    CONSTRAINT [FK_AgendasTelefonos_Agenda] FOREIGN KEY ([idAgendaTel]) REFERENCES [dbo].[Agenda] ([idAgenda])
);


GO

