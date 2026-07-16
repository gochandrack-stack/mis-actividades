/*=========================================================
 PROYECTO: ACTIVIDAD 1
 MATERIA: Lenguajes de Programación II
 BASE DE DATOS: EmpresaUNI
=========================================================*/

--=========================================================
-- CREAR BASE DE DATOS
--=========================================================

CREATE DATABASE EmpresaUNI;
GO

USE EmpresaUNI;
GO

--=========================================================
-- TABLA PUESTOS
--=========================================================

CREATE TABLE Puestos
(
    IdPuesto INT IDENTITY(1,1) PRIMARY KEY,
    CentroTrabajo VARCHAR(100) NOT NULL,
    NombrePuesto VARCHAR(100) NOT NULL,
    Descripcion VARCHAR(200)
);

--=========================================================
-- TABLA EMPLEADOS
--=========================================================

CREATE TABLE Empleados
(
    NoEmpleado INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    ApellidoPaterno VARCHAR(50) NOT NULL,
    ApellidoMaterno VARCHAR(50) NOT NULL,
    FechaNacimiento DATE NOT NULL,
    RFC VARCHAR(20) NOT NULL,
    IdPuesto INT NOT NULL,
    Directivo BIT NOT NULL,

    CONSTRAINT FK_Empleado_Puesto
        FOREIGN KEY(IdPuesto)
        REFERENCES Puestos(IdPuesto)
);

--=========================================================
-- TABLA DIRECTIVOS
--=========================================================

CREATE TABLE Directivos
(
    IdDirectivo INT IDENTITY(1,1) PRIMARY KEY,
    NoEmpleado INT NOT NULL,
    CentroSupervisa INT NOT NULL,
    PrestacionCombustible BIT NOT NULL,

    CONSTRAINT FK_Directivo_Empleado
        FOREIGN KEY(NoEmpleado)
        REFERENCES Empleados(NoEmpleado)
);

--=========================================================
-- INSERTAR PUESTOS
--=========================================================

INSERT INTO Puestos
(CentroTrabajo,NombrePuesto,Descripcion)
VALUES

('Centro Norte','Gerente','Administración General'),

('Centro Sur','Supervisor','Supervisión de Personal'),

('Centro Este','Auxiliar Administrativo','Apoyo Administrativo'),

('Centro Oeste','Contador','Área Financiera'),

('Corporativo','Director General','Dirección General');

--=========================================================
-- INSERTAR EMPLEADOS
--=========================================================

INSERT INTO Empleados
(
Nombre,
ApellidoPaterno,
ApellidoMaterno,
FechaNacimiento,
RFC,
IdPuesto,
Directivo
)

VALUES

('Eugenio','Cruz','Hernandez','1990-05-15','PELJ900515AA1',1,1),

('María','Gómez','Ruiz','1996-03-12','GORM960312AA2',2,0),

('Carlos','Hernández','Soto','1988-07-25','HESC880725AA3',3,0),

('Ana','Martínez','Luna','1992-10-19','MALA921019AA4',4,0),

('Luis','Ramírez','Torres','1985-12-05','RATL851205AA5',5,1);

--=========================================================
-- INSERTAR DIRECTIVOS
--=========================================================

INSERT INTO Directivos
(
NoEmpleado,
CentroSupervisa,
PrestacionCombustible
)

VALUES

(1,101,1),

(5,205,1);

--=========================================================
-- CONSULTAS
--=========================================================

SELECT * FROM Puestos;

SELECT * FROM Empleados;

SELECT * FROM Directivos;

--=========================================================
-- CONSULTA GENERAL
--=========================================================

SELECT

E.NoEmpleado,
E.Nombre,
E.ApellidoPaterno,
E.ApellidoMaterno,
P.NombrePuesto,
P.CentroTrabajo,
E.Directivo

FROM Empleados E

INNER JOIN Puestos P

ON E.IdPuesto=P.IdPuesto;

--=========================================================
-- CONSULTA DIRECTIVOS
--=========================================================

SELECT

E.Nombre,
E.ApellidoPaterno,
D.CentroSupervisa,
D.PrestacionCombustible

FROM Directivos D

INNER JOIN Empleados E

ON D.NoEmpleado=E.NoEmpleado;
