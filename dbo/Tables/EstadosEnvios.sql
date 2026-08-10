CREATE TABLE [dbo].[EstadosEnvios] (
    [idEstadoEnvio] INT          IDENTITY (1, 1) NOT NULL,
    [estadoEnvio]   VARCHAR (30) NULL,
    CONSTRAINT [PK__EstadosE__3C7B23661EA02213] PRIMARY KEY CLUSTERED ([idEstadoEnvio] ASC),
    CONSTRAINT [uq_estadoEnvio] UNIQUE NONCLUSTERED ([estadoEnvio] ASC)
);


GO

