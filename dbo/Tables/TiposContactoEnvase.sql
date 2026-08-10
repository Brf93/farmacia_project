CREATE TABLE [dbo].[TiposContactoEnvase] (
    [idTipoContactoEnvase] INT          IDENTITY (1, 1) NOT NULL,
    [tipo]                 VARCHAR (20) NOT NULL,
    [descripcion]          VARCHAR (50) NULL,
    CONSTRAINT [pk_tipoContactoEnvase] PRIMARY KEY CLUSTERED ([idTipoContactoEnvase] ASC),
    CONSTRAINT [UQ_TiposContactoEnvase_tipo] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

