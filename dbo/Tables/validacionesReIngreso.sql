CREATE TABLE [dbo].[validacionesReIngreso] (
    [idValidacionReIngreso] INT           IDENTITY (1, 1) NOT NULL,
    -- Nullable: una validacion de reingreso puede originarse en un lote rechazado en la
    -- RECEPCION del proveedor (via LotesRechazados/StockRechazados), no solo en una
    -- devolucion de cliente. Con NOT NULL, un rechazo de recepcion no se podia validar.
    [IdIngresoDevolucion]   INT           NULL,
    [idEntidadEmpleado]     INT           NOT NULL,
    [fechaValidacion]       DATETIME      NOT NULL,
    [aprobado]              BIT           NOT NULL,
    [observ]                VARCHAR (400) NULL,
    CONSTRAINT [PK__validaci__95272601F124F0D1] PRIMARY KEY CLUSTERED ([idValidacionReIngreso] ASC),
    CONSTRAINT [FK__validacio__idEnt__5B438874] FOREIGN KEY ([idEntidadEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__validacio__IdIng__5A4F643B] FOREIGN KEY ([IdIngresoDevolucion]) REFERENCES [dbo].[IngresosDevoluciones] ([IdIngresoDevolucion])
);


GO

