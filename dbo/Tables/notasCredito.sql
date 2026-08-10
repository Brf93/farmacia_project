CREATE TABLE [dbo].[notasCredito] (
    [idNotaCredito]     INT             NOT NULL,
    [idFactura]         INT             NOT NULL,
    [fechaEmision]      DATETIME        NULL,
    [monto]             DECIMAL (18, 2) NULL,
    [idDivisa]          INT             NOT NULL,
    [idMotivoNota]      INT             NOT NULL,
    [idEntidadEmpleado] INT             NOT NULL,
    PRIMARY KEY CLUSTERED ([idNotaCredito] ASC),
    CONSTRAINT [CK_MontoNotaCredito] CHECK ([monto]>(0)),
    FOREIGN KEY ([idMotivoNota]) REFERENCES [dbo].[MotivosNotas] ([idMotivoNota]),
    FOREIGN KEY ([idNotaCredito]) REFERENCES [dbo].[NotasComerciales] ([idNota]),
    CONSTRAINT [FK__notasCred__idDiv__5FD33367] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__notasCred__idEnt__61BB7BD9] FOREIGN KEY ([idEntidadEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__notasCred__idFac__5EDF0F2E] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura])
);


GO

