CREATE TABLE [dbo].[CondicionesComerciales] (
    [idCondicion]              INT             IDENTITY (1, 1) NOT NULL,
    [idMetodoPago]             INT             NOT NULL,
    [plazoEntrega]             VARCHAR (50)    NOT NULL,
    [idTipoPagoOC]             INT             NOT NULL,
    [montoPago]                DECIMAL (18, 2) NOT NULL,
    [fechaVencOC]              DATE            NOT NULL,
    [idEntidadSucursalEntrega] INT             NOT NULL,
    [descripcion]              VARCHAR (50)    NULL,
    CONSTRAINT [PK__Condicio__571DCF59766A2DB6] PRIMARY KEY CLUSTERED ([idCondicion] ASC),
    CONSTRAINT [CK_MontoPagoOC] CHECK ([montoPago]>=(0)),
    CONSTRAINT [FK__Condicion__idEnt__02925FBF] FOREIGN KEY ([idEntidadSucursalEntrega]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Condicion__idMet__038683F8] FOREIGN KEY ([idMetodoPago]) REFERENCES [dbo].[MetodosDePago] ([idMetodoPago]),
    CONSTRAINT [FK__Condicion__idTip__1B29035F] FOREIGN KEY ([idTipoPagoOC]) REFERENCES [dbo].[TiposDePagoOC] ([idTipoPagoOC])
);


GO

