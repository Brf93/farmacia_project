CREATE TABLE [dbo].[ViasDeAdministracion] (
    [idViaAdm] INT           IDENTITY (1, 1) NOT NULL,
    [via]      VARCHAR (120) NOT NULL,
    [simbolo]  VARCHAR (10)  NOT NULL,
    CONSTRAINT [PK__ViasDeAd__75E27F0C8F83D6B3] PRIMARY KEY CLUSTERED ([idViaAdm] ASC),
    CONSTRAINT [UQ_simbolo] UNIQUE NONCLUSTERED ([simbolo] ASC)
);


GO

