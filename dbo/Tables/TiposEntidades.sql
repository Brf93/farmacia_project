CREATE TABLE [dbo].[TiposEntidades] (
    [idTipoEntidad] INT           IDENTITY (1, 1) NOT NULL,
    [entidad]       VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposEnt__FAAE36A8BC17D7EC] PRIMARY KEY CLUSTERED ([idTipoEntidad] ASC),
    CONSTRAINT [UQ_TipoEntidad] UNIQUE NONCLUSTERED ([entidad] ASC)
);


GO

