CREATE TABLE [dbo].[TiposDeEnvases] (
    [idTipoEnvase]         INT           IDENTITY (1, 1) NOT NULL,
    [tipoEnvase]           VARCHAR (120) NOT NULL,
    [idTipoContactoEnvase] INT           NOT NULL,
    [idMaterialEnvase]     INT           NOT NULL,
    [descripcion]          VARCHAR (100) NULL,
    CONSTRAINT [PK__TiposDeE__2AF8B1B2318C3C7D] PRIMARY KEY CLUSTERED ([idTipoEnvase] ASC),
    CONSTRAINT [fk_tipoContactoEnvase] FOREIGN KEY ([idTipoContactoEnvase]) REFERENCES [dbo].[TiposContactoEnvase] ([idTipoContactoEnvase]),
    -- Faltaba: la columna referenciaba TiposMaterialEnvase pero sin FK declarada,
    -- asi que el motor no validaba nada. Verificado: 15 filas, 0 huerfanos.
    CONSTRAINT [fk_tipoMaterialEnvase] FOREIGN KEY ([idMaterialEnvase]) REFERENCES [dbo].[TiposMaterialEnvase] ([idTipoMaterial]),
    CONSTRAINT [UQ_tipoEnv] UNIQUE NONCLUSTERED ([tipoEnvase] ASC)
);


GO

