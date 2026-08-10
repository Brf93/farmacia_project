CREATE TABLE [dbo].[ReembolsosSolicitados] (
    [idReembolso]       INT      IDENTITY (1, 1) NOT NULL,
    [idVenta]           INT      NOT NULL,
    [fechaSolicitud]    DATETIME NOT NULL,
    [idMotivoReembolso] INT      NOT NULL,
    CONSTRAINT [PK__Reembols__E241C8CAB96F3EBE] PRIMARY KEY CLUSTERED ([idReembolso] ASC),
    CONSTRAINT [FK__Reembolso__idMot__66B53B20] FOREIGN KEY ([idMotivoReembolso]) REFERENCES [dbo].[motivosReembolsos] ([idMotivoReembolso]),
    CONSTRAINT [FK__Reembolso__idRee__67A95F59] FOREIGN KEY ([idReembolso]) REFERENCES [dbo].[Gestiones] ([idGestion]),
    CONSTRAINT [FK__Reembolso__idVen__65C116E7] FOREIGN KEY ([idVenta]) REFERENCES [dbo].[Ventas] ([IdVenta])
);


GO

