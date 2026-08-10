CREATE TABLE [dbo].[SolicitudesDevoluciones] (
    [idProductoDevuelto] INT      IDENTITY (1, 1) NOT NULL,
    [fechaSolicitud]     DATETIME NOT NULL,
    [idRemito]           INT      NOT NULL,
    CONSTRAINT [PK__Solicitu__BEA893B936DCCF7A] PRIMARY KEY CLUSTERED ([idProductoDevuelto] ASC),
    CONSTRAINT [FK__Solicitud__idRem__71F1E3A2] FOREIGN KEY ([idRemito]) REFERENCES [dbo].[remitos] ([idRemito])
);


GO

