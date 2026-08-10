CREATE TABLE [dbo].[Domicilios] (
    [idDomicilio]     INT           IDENTITY (1, 1) NOT NULL,
    [idTipoDomicilio] INT           NOT NULL,
    [calleNombre]     VARCHAR (120) NOT NULL,
    [calleNumero]     INT           NOT NULL,
    [dpto]            VARCHAR (20)  NULL,
    [codigoPostal]    VARCHAR (10)  NOT NULL,
    [idCiudad]        INT           NOT NULL,
    [Barrio]          VARCHAR (80)  NOT NULL,
    CONSTRAINT [PK__Domicili__7F6CE3D962C6E44F] PRIMARY KEY CLUSTERED ([idDomicilio] ASC),
    CONSTRAINT [CK_Domicilios_CalleNumero_Positive] CHECK ([calleNumero]>(0)),
    CONSTRAINT [FK__Domicilio__idTip__2AA05119] FOREIGN KEY ([idTipoDomicilio]) REFERENCES [dbo].[TiposDomicilio] ([idTipoDomicilio]),
    CONSTRAINT [fk_idCiudad] FOREIGN KEY ([idCiudad]) REFERENCES [dbo].[Ciudades] ([idCiudad])
);


GO

