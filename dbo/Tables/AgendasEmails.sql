CREATE TABLE [dbo].[AgendasEmails] (
    [idAgendaMail] INT           NOT NULL,
    [email]        VARCHAR (255) NULL,
    PRIMARY KEY CLUSTERED ([idAgendaMail] ASC),
    CONSTRAINT [FK_AgendasEmails_Agenda] FOREIGN KEY ([idAgendaMail]) REFERENCES [dbo].[Agenda] ([idAgenda])
);


GO

