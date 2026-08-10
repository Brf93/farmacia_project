CREATE TABLE [dbo].[DetallesCancelaciones] (
    [idDetCancelac]     INT             IDENTITY (1, 1) NOT NULL,
    [idHistOC]          INT             NOT NULL,
    [idMotivo]          INT             NOT NULL,
    [observ]            VARCHAR (400)   NOT NULL,
    [valorCancelado]    DECIMAL (18, 2) NOT NULL,
    [cantidadCancelada] VARCHAR (50)    NOT NULL,
    CONSTRAINT [PK__Detalles__C487AC1935D6AA4E] PRIMARY KEY CLUSTERED ([idDetCancelac] ASC),
    CONSTRAINT [CK_cantidadCancelada] CHECK ([cantidadCancelada]>(0)),
    CONSTRAINT [CK_cantidadValorCanc] CHECK ([valorCancelado]>(0)),
    CONSTRAINT [FK__DetallesC__idHis__3BCADD1B] FOREIGN KEY ([idHistOC]) REFERENCES [dbo].[HistorialesOrdenesCom] ([idHistOC]),
    CONSTRAINT [FK__DetallesC__idMot__324172E1] FOREIGN KEY ([idMotivo]) REFERENCES [dbo].[MotivosOCCancel] ([idMotivoCanc])
);


GO

