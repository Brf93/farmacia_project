CREATE TABLE [dbo].[ProductosFrio] (
    -- Sin IDENTITY: la columna es a la vez PK y FK hacia ProductosBase (subtipo con
    -- PK compartida, igual que ProductosMedicamentos). Con IDENTITY el motor generaba
    -- el valor y era imposible insertar el id de un producto existente sin
    -- SET IDENTITY_INSERT, o sea que la tabla no se podia usar.
    [idProductoBase]     INT            NOT NULL,
    [idEcalaTempreatura] INT            NOT NULL,
    [tempMaxima]         DECIMAL (6, 2) NOT NULL,
    [tempMinima]         DECIMAL (6, 2) NOT NULL,
    CONSTRAINT [PK__Producto__D63EA9CB0CCBB397] PRIMARY KEY CLUSTERED ([idProductoBase] ASC),
    CONSTRAINT [CK_Medic_Temperatura] CHECK ([tempMinima]<=[tempMaxima]),
    CONSTRAINT [FK__Productos__idEca__5B0E7E4A] FOREIGN KEY ([idEcalaTempreatura]) REFERENCES [dbo].[EscalasTemperatura] ([idEscalaTemperatura]),
    CONSTRAINT [FK__Productos__idPro__5A1A5A11] FOREIGN KEY ([idProductoBase]) REFERENCES [dbo].[ProductosBase] ([idProductoBase])
);


GO

