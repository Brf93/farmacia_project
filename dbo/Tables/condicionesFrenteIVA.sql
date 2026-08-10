CREATE TABLE [dbo].[condicionesFrenteIVA] (
    [idCondicionIVA] INT           IDENTITY (1, 1) NOT NULL,
    [condicion]      VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__condicio__414C9C80519EB5E3] PRIMARY KEY CLUSTERED ([idCondicionIVA] ASC),
    CONSTRAINT [uq_condicion] UNIQUE NONCLUSTERED ([condicion] ASC)
);


GO

