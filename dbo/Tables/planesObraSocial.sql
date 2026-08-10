CREATE TABLE [dbo].[planesObraSocial] (
    [idPlanObraSocial] INT           IDENTITY (1, 1) NOT NULL,
    [idObraSocial]     INT           NOT NULL,
    [nomPlan]          VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__planesOb__B3CC6F3AABECEF7E] PRIMARY KEY CLUSTERED ([idPlanObraSocial] ASC),
    CONSTRAINT [FK__planesObr__idObr__2D47B39A] FOREIGN KEY ([idObraSocial]) REFERENCES [dbo].[obrasSociales] ([idObraSocial])
);


GO

