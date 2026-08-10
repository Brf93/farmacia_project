CREATE TABLE [dbo].[DetallesFacturasOOSS] (
    [IdDetalleFacturaOOSS] INT             IDENTITY (1, 1) NOT NULL,
    [idFacturaOOSS]        INT             NOT NULL,
    [idProductoObraSocial] INT             NOT NULL,
    [monto]                DECIMAL (12, 2) NOT NULL,
    [observ]               VARCHAR (400)   NULL,
    [idDivisa]             INT             NOT NULL,
    CONSTRAINT [PK__Detalles__79556FC3DC0F527F] PRIMARY KEY CLUSTERED ([IdDetalleFacturaOOSS] ASC),
    CONSTRAINT [CK_montoDetFactOOSS] CHECK ([monto]>(0)),
    CONSTRAINT [FK__DetallesF__idFac__73DA2C14] FOREIGN KEY ([idFacturaOOSS]) REFERENCES [dbo].[FacturasOOSS] ([IdFacturaOOSS]),
    CONSTRAINT [FK__DetallesF__idPro__72E607DB] FOREIGN KEY ([idProductoObraSocial]) REFERENCES [dbo].[DetallesPreciosProdOOSS] ([idProductoObraSocial]),
    CONSTRAINT [fk_DivisaOOSS] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa])
);


GO

