CREATE TABLE [dbo].[Motivos] (
    [idMotivo] INT           IDENTITY (1, 1) NOT NULL,
    [motivo]   VARCHAR (120) NULL,
    CONSTRAINT [PK__Motivos__93FD4048AE163B01] PRIMARY KEY CLUSTERED ([idMotivo] ASC),
    CONSTRAINT [UQ_Motivo] UNIQUE NONCLUSTERED ([motivo] ASC)
);


GO

