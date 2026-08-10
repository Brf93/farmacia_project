CREATE TABLE [dbo].[GestionesTipo] (
    [idGestionTipo] INT          IDENTITY (1, 1) NOT NULL,
    [gestion]       VARCHAR (50) NULL,
    CONSTRAINT [PK__Gestione__E19B222B207E1E4E] PRIMARY KEY CLUSTERED ([idGestionTipo] ASC),
    CONSTRAINT [UQ_GestionesTipo] UNIQUE NONCLUSTERED ([idGestionTipo] ASC)
);


GO

