CREATE TABLE [dbo].[ReportesAfiliados] (
    [idReporteAfiliado] INT      IDENTITY (1, 1) NOT NULL,
    [fechaCreacion]     DATETIME NOT NULL,
    [idObraSocial]      INT      NOT NULL,
    CONSTRAINT [PK__Reportes__DB9E8D56E65E9882] PRIMARY KEY CLUSTERED ([idReporteAfiliado] ASC),
    CONSTRAINT [FK__ReportesA__idObr__695C9DA1] FOREIGN KEY ([idObraSocial]) REFERENCES [dbo].[obrasSociales] ([idObraSocial])
);


GO

