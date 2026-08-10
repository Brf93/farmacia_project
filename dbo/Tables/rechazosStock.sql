CREATE TABLE [dbo].[rechazosStock] (
    [idValidacionReIngreso] INT NOT NULL,
    [idStockRechazo]        INT NOT NULL,
    CONSTRAINT [PK__rechazos__952726011964047E] PRIMARY KEY CLUSTERED ([idValidacionReIngreso] ASC, [idStockRechazo] ASC),
    CONSTRAINT [FK__rechazosS__idSto__4242D080] FOREIGN KEY ([idStockRechazo]) REFERENCES [dbo].[StockRechazados] ([idStockRechazo]),
    CONSTRAINT [FK__rechazosS__idVal__558AAF1E] FOREIGN KEY ([idValidacionReIngreso]) REFERENCES [dbo].[validacionesReIngreso] ([idValidacionReIngreso])
);


GO

