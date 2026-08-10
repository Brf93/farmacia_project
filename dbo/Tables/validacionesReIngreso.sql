CREATE TABLE [dbo].[validacionesReIngreso] (
    [idValidacionReIngreso] INT           IDENTITY (1, 1) NOT NULL,
    [IdIngresoDevolucion]   INT           NOT NULL,
    [idEntidadEmpleado]     INT           NOT NULL,
    [fechaValidacion]       DATETIME      NOT NULL,
    [aprobado]              BIT           NOT NULL,
    [observ]                VARCHAR (400) NULL,
    CONSTRAINT [PK__validaci__95272601F124F0D1] PRIMARY KEY CLUSTERED ([idValidacionReIngreso] ASC),
    CONSTRAINT [FK__validacio__idEnt__5B438874] FOREIGN KEY ([idEntidadEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__validacio__IdIng__5A4F643B] FOREIGN KEY ([IdIngresoDevolucion]) REFERENCES [dbo].[IngresosDevoluciones] ([IdIngresoDevolucion])
);


GO

