CREATE TABLE [dbo].[notasDebito] (
    [idNotaDebito]      INT             NOT NULL,
    [idFactura]         INT             NOT NULL,
    [fechaEmision]      DATETIME        NULL,
    [monto]             DECIMAL (18, 2) NULL,
    [idDivisa]          INT             NOT NULL,
    [idMotivoNota]      INT             NOT NULL,
    [idEntidadEmpleado] INT             NOT NULL,
    PRIMARY KEY CLUSTERED ([idNotaDebito] ASC),
    CONSTRAINT [CK_MontoNotaDebito] CHECK ([monto]>(0)),
    FOREIGN KEY ([idMotivoNota]) REFERENCES [dbo].[MotivosNotas] ([idMotivoNota]),
    FOREIGN KEY ([idNotaDebito]) REFERENCES [dbo].[NotasComerciales] ([idNota]),
    CONSTRAINT [FK__notasDebi__idDiv__658C0CBD] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__notasDebi__idEnt__6774552F] FOREIGN KEY ([idEntidadEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__notasDebi__idFac__6497E884] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura])
);


GO

