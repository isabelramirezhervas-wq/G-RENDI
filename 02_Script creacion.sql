-- ============================================================
-- G-RENDI - CREACION DE TABLAS DE BBDD PILOTO (Microsoft Access)
-- Archivo: 02_Script creacion.sql
-- Ejecutar las sentencias por separado en consultas de
-- Definicion de datos de Access, en el orden indicado.
-- La base de datos PILOT.accdb es proporcionada previamente por G-RENDI.
-- ============================================================

-- 1. ROLES
CREATE TABLE Roles (
    idRol AUTOINCREMENT CONSTRAINT PK_Roles PRIMARY KEY,
    nombreRol TEXT(30) NOT NULL,
    descripcion MEMO
);

-- 2. DEPARTAMENTOS
CREATE TABLE Departamentos (
    idDepartamento AUTOINCREMENT CONSTRAINT PK_Departamentos PRIMARY KEY,
    nombre TEXT(60) NOT NULL,
    descripcion MEMO
);

-- 3. EMPLEADOS
CREATE TABLE Empleados (
    idEmpleado AUTOINCREMENT CONSTRAINT PK_Empleados PRIMARY KEY,
    nombre TEXT(50) NOT NULL,
    apellidos TEXT(100) NOT NULL,
    email TEXT(100),
    telefono TEXT(20),
    fechaContratacion DATETIME NOT NULL,
    idDepartamento LONG NOT NULL,
    CONSTRAINT FK_Empleados_Departamentos
        FOREIGN KEY (idDepartamento)
        REFERENCES Departamentos (idDepartamento)
);

-- 4. USUARIOS
CREATE TABLE Usuarios (
    idUsuario AUTOINCREMENT CONSTRAINT PK_Usuarios PRIMARY KEY,
    nombreUsuario TEXT(50) NOT NULL,
    hashContrasena TEXT(255) NOT NULL,
    activo YESNO NOT NULL,
    fechaAlta DATETIME NOT NULL,
    idRol LONG NOT NULL,
    idEmpleado LONG,
    CONSTRAINT FK_Usuarios_Roles
        FOREIGN KEY (idRol)
        REFERENCES Roles (idRol),
    CONSTRAINT FK_Usuarios_Empleados
        FOREIGN KEY (idEmpleado)
        REFERENCES Empleados (idEmpleado)
);

-- 5. TAREAS
CREATE TABLE Tareas (
    idTarea AUTOINCREMENT CONSTRAINT PK_Tareas PRIMARY KEY,
    titulo TEXT(100) NOT NULL,
    descripcion MEMO,
    fechaCreacion DATETIME NOT NULL,
    fechaInicio DATETIME,
    fechaVencimiento DATETIME NOT NULL,
    estado TEXT(20) NOT NULL,
    idEmpleado LONG NOT NULL,
    idUsuarioCreador LONG NOT NULL,
    CONSTRAINT FK_Tareas_Empleados
        FOREIGN KEY (idEmpleado)
        REFERENCES Empleados (idEmpleado),
    CONSTRAINT FK_Tareas_Usuarios
        FOREIGN KEY (idUsuarioCreador)
        REFERENCES Usuarios (idUsuario)
);

-- 6. INCIDENCIAS
CREATE TABLE Incidencias (
    idIncidencia AUTOINCREMENT CONSTRAINT PK_Incidencias PRIMARY KEY,
    descripcion MEMO NOT NULL,
    fechaRegistro DATETIME NOT NULL,
    fechaResolucion DATETIME,
    estado TEXT(20) NOT NULL,
    prioridad TEXT(20) NOT NULL,
    idTarea LONG,
    idUsuarioRegistra LONG NOT NULL,
    CONSTRAINT FK_Incidencias_Tareas
        FOREIGN KEY (idTarea)
        REFERENCES Tareas (idTarea),
    CONSTRAINT FK_Incidencias_Usuarios
        FOREIGN KEY (idUsuarioRegistra)
        REFERENCES Usuarios (idUsuario)
);

-- 7. INDICADORES KPI
CREATE TABLE IndicadoresKPI (
    idKPI AUTOINCREMENT CONSTRAINT PK_IndicadoresKPI PRIMARY KEY,
    nombre TEXT(100) NOT NULL,
    descripcion MEMO,
    formula MEMO NOT NULL,
    objetivo DOUBLE NOT NULL,
    unidadMedida TEXT(20) NOT NULL,
    periodicidad TEXT(30) NOT NULL,
    activo YESNO NOT NULL,
    idDepartamento LONG,
    valorActual DOUBLE NOT NULL,
    desviacion DOUBLE NOT NULL,
    CONSTRAINT FK_KPI_Departamentos
        FOREIGN KEY (idDepartamento)
        REFERENCES Departamentos (idDepartamento)
);

-- Indices unicos para evitar duplicados y materializar la relacion
-- opcional 1:1 entre Empleados y Usuarios.
CREATE UNIQUE INDEX UX_Roles_Nombre ON Roles (nombreRol);
CREATE UNIQUE INDEX UX_Departamentos_Nombre ON Departamentos (nombre);
CREATE UNIQUE INDEX UX_Usuarios_Nombre ON Usuarios (nombreUsuario);
CREATE UNIQUE INDEX UX_Usuarios_Empleado ON Usuarios (idEmpleado);