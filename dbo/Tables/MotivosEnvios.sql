CREATE TABLE [dbo].[MotivosEnvios] (
    [idMotivoEnvio] INT           IDENTITY (1, 1) NOT NULL,
    [motivo]        VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__MotivosE__895F41261D1624F6] PRIMARY KEY CLUSTERED ([idMotivoEnvio] ASC)
);


GO

