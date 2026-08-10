CREATE TABLE [dbo].[Empleados] (
    [idEmpleado]      INT           NOT NULL,
    [idTipoIdFiscal]  INT           NOT NULL,
    [nomEmp]          VARCHAR (120) NOT NULL,
    [apeEmp]          VARCHAR (120) NOT NULL,
    [idTipoEmpleado]  INT           NOT NULL,
    [estado]          BIT           NOT NULL,
    [nroFiscal]       VARCHAR (20)  NOT NULL,
    [fechaAlta]       DATETIME      NOT NULL,
    [fechaNacimiento] DATE          NOT NULL,
    CONSTRAINT [PK__Empleado__5295297CA7E92E95] PRIMARY KEY CLUSTERED ([idEmpleado] ASC),
    CONSTRAINT [FK__Empleados__idEmp__7DCDAAA2] FOREIGN KEY ([idEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Empleados__idTip__047AA831] FOREIGN KEY ([idTipoIdFiscal]) REFERENCES [dbo].[TiposIdFiscal] ([idTipoIdFiscal]),
    CONSTRAINT [FK__Empleados__idTip__075714DC] FOREIGN KEY ([idTipoEmpleado]) REFERENCES [dbo].[TiposEmpleados] ([idTipo]),
    CONSTRAINT [UQ_EmpNroFiscal] UNIQUE NONCLUSTERED ([nroFiscal] ASC)
);


GO

