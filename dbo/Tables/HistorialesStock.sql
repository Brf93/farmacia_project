CREATE TABLE [dbo].[HistorialesStock] (
    [idHistorialStock]  INT      IDENTITY (1, 1) NOT NULL,
    [idLote]            INT      NOT NULL,
    [idEntidadSucursal] INT      NOT NULL,
    [cantidadAfectada]  INT      NOT NULL,
    [idTipoOperacion]   INT      NOT NULL,
    [fechaActualiz]     DATETIME NOT NULL,
    CONSTRAINT [PK__Historia__A488C8CA83B85185] PRIMARY KEY CLUSTERED ([idHistorialStock] ASC),
    CONSTRAINT [ck_HistStockCant] CHECK ([cantidadAfectada]>(0)),
    CONSTRAINT [FK__Historial__idEnt__436BFEE3] FOREIGN KEY ([idEntidadSucursal]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Historial__idLot__4183B671] FOREIGN KEY ([idLote]) REFERENCES [dbo].[Lotes] ([idLote]),
    CONSTRAINT [FK__Historial__idTip__4277DAAA] FOREIGN KEY ([idTipoOperacion]) REFERENCES [dbo].[TiposOperaciones] ([idTipoOperacion])
);


GO

