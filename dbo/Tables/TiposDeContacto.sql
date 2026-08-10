CREATE TABLE [dbo].[TiposDeContacto] (
    [idTipoContacto] INT           IDENTITY (1, 1) NOT NULL,
    [tipoContacto]   VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposDeC__EF7BE775261DD6A3] PRIMARY KEY CLUSTERED ([idTipoContacto] ASC),
    CONSTRAINT [UQ_tipoContacto] UNIQUE NONCLUSTERED ([tipoContacto] ASC)
);


GO

