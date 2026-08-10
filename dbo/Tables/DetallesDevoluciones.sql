CREATE TABLE [dbo].[DetallesDevoluciones] (
    [idDetDevolucion]     INT             IDENTITY (1, 1) NOT NULL,
    [idProductoDevuelto]  INT             NOT NULL,
    [idMotivo]            INT             NOT NULL,
    [observ]              VARCHAR (400)   NOT NULL,
    [valorInsDevuelto]    DECIMAL (18, 2) NOT NULL,
    [cantidadInsDevuelto] INT             NOT NULL,
    [idProductoSKU]       INT             NOT NULL,
    CONSTRAINT [PK__Detalles__F5F8EF79AC01F6B3] PRIMARY KEY CLUSTERED ([idDetDevolucion] ASC),
    CONSTRAINT [CK_CantInsDev] CHECK ([cantidadInsDevuelto]>(0)),
    CONSTRAINT [CK_ValorInsDev] CHECK ([valorInsDevuelto]>(0)),
    CONSTRAINT [FK__DetallesD__idMot__6C6E1476] FOREIGN KEY ([idMotivo]) REFERENCES [dbo].[MotivosDevolucionesProveedor] ([idMotivoDev]),
    CONSTRAINT [FK__DetallesD__idPro__025D5595] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__DetallesD__idPro__4F9CCB9E] FOREIGN KEY ([idProductoDevuelto]) REFERENCES [dbo].[SolicitudesDevoluciones] ([idProductoDevuelto])
);


GO

