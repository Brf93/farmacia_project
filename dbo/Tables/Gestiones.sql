CREATE TABLE [dbo].[Gestiones] (
    [idGestion]     INT IDENTITY (1, 1) NOT NULL,
    [idGestionTipo] INT NOT NULL,
    CONSTRAINT [PK__Gestione__972EA26F0785E562] PRIMARY KEY CLUSTERED ([idGestion] ASC),
    CONSTRAINT [FK__Gestiones__idGes__15A53433] FOREIGN KEY ([idGestionTipo]) REFERENCES [dbo].[GestionesTipo] ([idGestionTipo])
);


GO

