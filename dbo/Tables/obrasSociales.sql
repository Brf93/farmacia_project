CREATE TABLE [dbo].[obrasSociales] (
    [idObraSocial]   INT           NOT NULL,
    [cuitObraSocial] VARCHAR (50)  NOT NULL,
    [nomObraSocial]  VARCHAR (120) NOT NULL,
    [fechaAlta]      DATETIME      NULL,
    CONSTRAINT [PK__obrasSoc__708D923CD463E732] PRIMARY KEY CLUSTERED ([idObraSocial] ASC),
    CONSTRAINT [UQ_CuitOOSS] UNIQUE NONCLUSTERED ([cuitObraSocial] ASC)
);


GO

