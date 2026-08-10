CREATE TABLE [dbo].[EstadosLotes] (
    [idEstado] INT          IDENTITY (1, 1) NOT NULL,
    [estado]   VARCHAR (30) NOT NULL,
    CONSTRAINT [PK__EstadosL__62EA894AA5D2FFD1] PRIMARY KEY CLUSTERED ([idEstado] ASC),
    CONSTRAINT [UQ_estadoLotes] UNIQUE NONCLUSTERED ([estado] ASC)
);


GO

