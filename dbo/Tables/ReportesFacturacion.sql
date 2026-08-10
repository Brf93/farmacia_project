CREATE TABLE [dbo].[ReportesFacturacion] (
    [idReporteFactura] INT      IDENTITY (1, 1) NOT NULL,
    [fechaCreacion]    DATETIME NOT NULL,
    [idEntidadCliente] INT      NOT NULL,
    CONSTRAINT [PK__Reportes__67F40F330C920C39] PRIMARY KEY CLUSTERED ([idReporteFactura] ASC),
    CONSTRAINT [FK__ReportesF__idEnt__21D600EE] FOREIGN KEY ([idEntidadCliente]) REFERENCES [dbo].[Entidades] ([idEntidad])
);


GO

