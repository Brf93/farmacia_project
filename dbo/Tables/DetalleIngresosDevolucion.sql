CREATE TABLE [dbo].[DetalleIngresosDevolucion] (
    [IdDetalleIngresoDev] INT           IDENTITY (1, 1) NOT NULL,
    [IdIngresoDevolucion] INT           NOT NULL,
    [idLote]              INT           NOT NULL,
    [IdProductoSKU]       INT           NOT NULL,
    [cantidad]            INT           NOT NULL,
    [observ]              VARCHAR (400) NOT NULL,
    CONSTRAINT [PK__DetalleI__764734FA1C93448D] PRIMARY KEY CLUSTERED ([IdDetalleIngresoDev] ASC),
    CONSTRAINT [CK_cantidadIngrDev] CHECK ([cantidad]>(0)),
    CONSTRAINT [FK__DetalleIn__IdIng__51BA1E3A] FOREIGN KEY ([IdIngresoDevolucion]) REFERENCES [dbo].[IngresosDevoluciones] ([IdIngresoDevolucion]),
    CONSTRAINT [FK__DetalleIn__idLot__52AE4273] FOREIGN KEY ([idLote]) REFERENCES [dbo].[Lotes] ([idLote]),
    CONSTRAINT [FK__DetalleIn__IdPro__53A266AC] FOREIGN KEY ([IdProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

