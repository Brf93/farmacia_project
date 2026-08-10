CREATE TABLE [dbo].[TiposEmpleados] (
    [idTipo] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]   VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposEmp__BDD0DFE1A75DED2C] PRIMARY KEY CLUSTERED ([idTipo] ASC),
    CONSTRAINT [UQ_TipoEmpleado] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

