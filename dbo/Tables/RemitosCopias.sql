CREATE TABLE [dbo].[RemitosCopias] (
    [idRemito]    INT NOT NULL,
    [idCopiaTipo] INT NOT NULL,
    CONSTRAINT [PK_RemitosCopias] PRIMARY KEY CLUSTERED ([idRemito] ASC, [idCopiaTipo] ASC),
    CONSTRAINT [fk_CopiaTipo] FOREIGN KEY ([idCopiaTipo]) REFERENCES [dbo].[CopiasRemitos] ([idCopiaTipo]),
    CONSTRAINT [fk_Remito] FOREIGN KEY ([idRemito]) REFERENCES [dbo].[remitos] ([idRemito])
);


GO

