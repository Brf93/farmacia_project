CREATE TABLE [dbo].[PrincipiosActivos] (
    [idPrincipioActivo] INT          IDENTITY (1, 1) NOT NULL,
    [principioActivo]   VARCHAR (50) NOT NULL,
    CONSTRAINT [PK__Principi__53ED88B4942049E8] PRIMARY KEY CLUSTERED ([idPrincipioActivo] ASC),
    CONSTRAINT [UQ_pincActiv] UNIQUE NONCLUSTERED ([principioActivo] ASC)
);


GO

