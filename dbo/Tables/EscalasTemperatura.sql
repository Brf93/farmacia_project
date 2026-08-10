CREATE TABLE [dbo].[EscalasTemperatura] (
    [idEscalaTemperatura] INT          IDENTITY (1, 1) NOT NULL,
    [escala]              VARCHAR (20) NOT NULL,
    [letra]               CHAR (1)     NOT NULL,
    CONSTRAINT [PK__EscalasT__B63974D935E81591] PRIMARY KEY CLUSTERED ([idEscalaTemperatura] ASC),
    CONSTRAINT [UQ_EscalaTemp] UNIQUE NONCLUSTERED ([escala] ASC),
    CONSTRAINT [UQ_LetraEscala] UNIQUE NONCLUSTERED ([letra] ASC)
);


GO

