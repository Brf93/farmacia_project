CREATE TABLE [dbo].[IngresosDevoluciones] (
    [IdIngresoDevolucion] INT      IDENTITY (1, 1) NOT NULL,
    [IdEntidadEmpleado]   INT      NOT NULL,
    [fechaIngreso]        DATETIME NOT NULL,
    [idGestion]           INT      NOT NULL,
    CONSTRAINT [PK__Ingresos__B97830C943B42D85] PRIMARY KEY CLUSTERED ([IdIngresoDevolucion] ASC),
    CONSTRAINT [FK__IngresosD__IdEnt__4DE98D56] FOREIGN KEY ([IdEntidadEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__IngresosD__idGes__4EDDB18F] FOREIGN KEY ([idGestion]) REFERENCES [dbo].[Gestiones] ([idGestion])
);


GO

