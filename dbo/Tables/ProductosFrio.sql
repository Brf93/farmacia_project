CREATE TABLE [dbo].[ProductosFrio] (
    [idProductoBase]     INT            IDENTITY (1, 1) NOT NULL,
    [idEcalaTempreatura] INT            NOT NULL,
    [tempMaxima]         DECIMAL (6, 2) NOT NULL,
    [tempMinima]         DECIMAL (6, 2) NOT NULL,
    CONSTRAINT [PK__Producto__D63EA9CB0CCBB397] PRIMARY KEY CLUSTERED ([idProductoBase] ASC),
    CONSTRAINT [CK_Medic_Temperatura] CHECK ([tempMinima]<=[tempMaxima]),
    CONSTRAINT [FK__Productos__idEca__5B0E7E4A] FOREIGN KEY ([idEcalaTempreatura]) REFERENCES [dbo].[EscalasTemperatura] ([idEscalaTemperatura]),
    CONSTRAINT [FK__Productos__idPro__5A1A5A11] FOREIGN KEY ([idProductoBase]) REFERENCES [dbo].[ProductosBase] ([idProductoBase])
);


GO

