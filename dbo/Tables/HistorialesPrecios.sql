CREATE TABLE [dbo].[HistorialesPrecios] (
    [idHistorialPrecio] INT             IDENTITY (1, 1) NOT NULL,
    [idProductoSKU]     INT             NOT NULL,
    [idOrigenTipo]      INT             NOT NULL,
    [idListaOrigen]     INT             NOT NULL,
    [vigenciaDesde]     DATETIME        NOT NULL,
    [vigenciaHasta]     DATETIME        NOT NULL,
    [idMotivo]          INT             NOT NULL,
    [precioNeto]        DECIMAL (10, 2) NOT NULL,
    [alicuota]          DECIMAL (4, 2)  NOT NULL,
    [idTipoImpuesto]    INT             NOT NULL,
    [IdDivisa]          INT             NOT NULL,
    [observaciones]     VARCHAR (400)   NULL,
    CONSTRAINT [PK__Historia__C5479D3BB900B89F] PRIMARY KEY CLUSTERED ([idHistorialPrecio] ASC),
    -- Corregido: decia >=(1) AND <=(100). El >=1 rechazaba la alicuota 0 y dejaba afuera
    -- a los productos exentos de IVA (habitual en medicamentos). El <=100 no coincidia
    -- con DECIMAL(4,2), que no puede almacenar 100: el valor pasaba el CHECK y fallaba
    -- despues con "arithmetic overflow". Verificado contra SQL Server 2022.
    CONSTRAINT [ck_HistPedAli] CHECK ([alicuota]>=(0) AND [alicuota]<(100)),
    CONSTRAINT [ck_HistPedPrecio] CHECK ([precioNeto]>(0)),
    -- Corregido: decia [vigenciaDesde]<[vigenciaDesde], que es siempre FALSO y hacia
    -- imposible insertar cualquier fila. Verificado empiricamente contra SQL Server 2022.
    CONSTRAINT [ck_HistPedVigencia] CHECK ([vigenciaDesde]<[vigenciaHasta]),
    CONSTRAINT [FK__Historial__IdDiv__4CF5691D] FOREIGN KEY ([IdDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__Historial__idLis__4830B400] FOREIGN KEY ([idListaOrigen]) REFERENCES [dbo].[ListasOrigen] ([idListaOrigen]),
    CONSTRAINT [FK__Historial__idMot__46486B8E] FOREIGN KEY ([idMotivo]) REFERENCES [dbo].[Motivos] ([idMotivo]),
    CONSTRAINT [FK__Historial__idOri__473C8FC7] FOREIGN KEY ([idOrigenTipo]) REFERENCES [dbo].[tiposPrecios] ([idOrigenTipo]),
    CONSTRAINT [FK__Historial__idPro__4B0D20AB] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__Historial__idTip__4C0144E4] FOREIGN KEY ([idTipoImpuesto]) REFERENCES [dbo].[TiposDeImpuestos] ([idTipoImpuesto])
);


GO

