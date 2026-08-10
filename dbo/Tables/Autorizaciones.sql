CREATE TABLE [dbo].[Autorizaciones] (
    [idAutorizacion]    INT           IDENTITY (1, 1) NOT NULL,
    [fechaRealizada]    DATETIME      NOT NULL,
    [observ]            VARCHAR (300) NULL,
    [idEntidadEmpleado] INT           NOT NULL,
    [autorizado]        BIT           NOT NULL,
    CONSTRAINT [PK__Autoriza__03CFB86A098BF562] PRIMARY KEY CLUSTERED ([idAutorizacion] ASC),
    CONSTRAINT [FK__Autorizac__idEnt__12C8C788] FOREIGN KEY ([idEntidadEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad])
);


GO

