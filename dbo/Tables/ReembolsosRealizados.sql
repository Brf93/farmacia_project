CREATE TABLE [dbo].[ReembolsosRealizados] (
    [idReembolsoRealizado] INT      IDENTITY (1, 1) NOT NULL,
    [idReembolso]          INT      NOT NULL,
    [idEntidadCliente]     INT      NOT NULL,
    [fechaReembolso]       DATETIME NOT NULL,
    [idNotaCredito]        INT      NOT NULL,
    CONSTRAINT [PK__Reembols__4BBF46782E16528D] PRIMARY KEY CLUSTERED ([idReembolsoRealizado] ASC),
    CONSTRAINT [FK__Reembolso__idEnt__61F08603] FOREIGN KEY ([idEntidadCliente]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Reembolso__idNot__62E4AA3C] FOREIGN KEY ([idNotaCredito]) REFERENCES [dbo].[NotasComerciales] ([idNota]),
    CONSTRAINT [FK__Reembolso__idRee__64CCF2AE] FOREIGN KEY ([idReembolso]) REFERENCES [dbo].[ReembolsosSolicitados] ([idReembolso])
);


GO

