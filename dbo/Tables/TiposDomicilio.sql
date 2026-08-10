CREATE TABLE [dbo].[TiposDomicilio] (
    [idTipoDomicilio] INT           IDENTITY (1, 1) NOT NULL,
    [tipoDomicilio]   VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposDom__4F160C857AEBB0DB] PRIMARY KEY CLUSTERED ([idTipoDomicilio] ASC),
    CONSTRAINT [UQ_TipoDomicilio] UNIQUE NONCLUSTERED ([tipoDomicilio] ASC)
);


GO

