CREATE TABLE [dbo].[DetallesEnvios] (
    [idDetallesEnvios]   INT            IDENTITY (1, 1) NOT NULL,
    [idEnvio]            INT            NOT NULL,
    [nroBulto]           INT            NOT NULL,
    [cantidadBultos]     INT            NOT NULL,
    [esFragil]           BIT            NOT NULL,
    [peso]               DECIMAL (4, 2) NOT NULL,
    [idUnidadMedidaPeso] INT            NOT NULL,
    CONSTRAINT [PK__Detalles__3669784B7B7B6DB8] PRIMARY KEY CLUSTERED ([idDetallesEnvios] ASC),
    CONSTRAINT [CK_cantidadBulto] CHECK ([cantidadBultos]>(0)),
    CONSTRAINT [CK_nroBulto] CHECK ([nroBulto]>(0)),
    CONSTRAINT [CK_peso] CHECK ([peso]>(0)),
    CONSTRAINT [FK__DetallesE__idEnv__3429BB53] FOREIGN KEY ([idEnvio]) REFERENCES [dbo].[Envios] ([idEnvio]),
    CONSTRAINT [FK__DetallesE__idUni__351DDF8C] FOREIGN KEY ([idUnidadMedidaPeso]) REFERENCES [dbo].[UnidadesPesos] ([idUnidadMedidaPeso])
);


GO

