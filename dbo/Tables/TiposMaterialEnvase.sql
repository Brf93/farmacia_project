CREATE TABLE [dbo].[TiposMaterialEnvase] (
    [idTipoMaterial] INT          IDENTITY (1, 1) NOT NULL,
    [tipo]           VARCHAR (20) NOT NULL,
    CONSTRAINT [pk_tipoMaterial] PRIMARY KEY CLUSTERED ([idTipoMaterial] ASC),
    CONSTRAINT [UQ_TIpoEnvase] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

