-- ============================================================
-- G-RENDI - DATOS INICIALES BBDD PILOTO (Microsoft Access)
-- Archivo: 03_Script inicializacion.sql
-- Ejecutar en base piloto.
-- Las claves Autonumeracion se generan automaticamente.
-- Las consultas SELECT recuperan los identificadores por nombre,
-- por lo que no es necesario asignar valores a las claves PK.
-- ============================================================

-- ROLES (2 registros: los dos perfiles definidos en el proyecto)
INSERT INTO Roles (nombreRol, descripcion)
VALUES ('Administrador', 'Gestion general de la aplicacion y de sus datos');

INSERT INTO Roles (nombreRol, descripcion)
VALUES ('Responsable de departamento', 'Gestion y consulta dentro de su departamento');

-- DEPARTAMENTOS
INSERT INTO Departamentos ( nombre, descripcion )
VALUES ('Produccion', 'Control de fabricación, órdenes y procesos');

INSERT INTO Departamentos ( nombre, descripcion )
VALUES ('Compras', 'Gestión de pedidos, control de proveedores y aprovisionamiento');

INSERT INTO Departamentos ( nombre, descripcion )
VALUES ('Adm. y Finanzas', 'Gestion administrativa y documental');

INSERT INTO Departamentos ( nombre, descripcion )
VALUES ('Calidad', 'Inspecciones, normativas y no conformidades');

INSERT INTO Departamentos ( nombre, descripcion )
VALUES ('Recursos Humanos', 'Gestion del personal');

-- EMPLEADOS (la FK se obtiene buscando el departamento)
INSERT INTO Empleados (nombre, apellidos, email, telefono, fechaContratacion, idDepartamento)
SELECT 'Laura', 'Garcia Lopez', 'laura.garcia@grendi.local', '600100101', #10/01/2024#, idDepartamento
FROM Departamentos WHERE nombre='Calidad';

INSERT INTO Empleados (nombre, apellidos, email, telefono, fechaContratacion, idDepartamento)
SELECT 'Carlos', 'Martinez Ruiz', 'carlos.martinez@grendi.local', '600100102', #02/15/2023#, idDepartamento
FROM Departamentos WHERE nombre='Recursos Humanos';

INSERT INTO Empleados (nombre, apellidos, email, telefono, fechaContratacion, idDepartamento)
SELECT 'Ana', 'Sanchez Perez', 'ana.sanchez@grendi.local', '600100103', #06/12/2022#, idDepartamento
FROM Departamentos WHERE nombre='Produccion';

INSERT INTO Empleados (nombre, apellidos, email, telefono, fechaContratacion, idDepartamento)
SELECT 'Javier', 'Lopez Martin', 'javier.lopez@grendi.local', '600100104', #09/05/2023#, idDepartamento
FROM Departamentos WHERE nombre='Adm. y Finanzas';

INSERT INTO Empleados (nombre, apellidos, email, telefono, fechaContratacion, idDepartamento)
SELECT 'Marta', 'Fernandez Diaz', 'marta.fernandez@grendi.local', '600100105', #03/18/2021#, idDepartamento
FROM Departamentos WHERE nombre='Compras';

INSERT INTO Empleados (nombre, apellidos, email, telefono, fechaContratacion, idDepartamento)
SELECT 'Pablo', 'Gomez Torres', 'pablo.gomez@grendi.local', '600100106', #11/20/2022#, idDepartamento
FROM Departamentos WHERE nombre='Produccion';

-- USUARIOS
-- En este prototipo se incluyen hashes de demostracion no utilizables
-- como contrasenas reales. Sustituirlos por hashes calculados desde VBA.
INSERT INTO Usuarios (nombreUsuario, hashContrasena, activo, fechaAlta, idRol, idEmpleado)
SELECT 'admin', 'admin123', True, #11/01/2026#,
       Roles.idRol, Null
FROM Roles WHERE nombreRol='Administrador';

INSERT INTO Usuarios (nombreUsuario, hashContrasena, activo, fechaAlta, idRol, idEmpleado)
SELECT 'laura', 'laura1988', True, #11/01/2026#,
       Roles.idRol, Empleados.idEmpleado
FROM Roles, Empleados
WHERE Roles.nombreRol='Responsable de departamento'
  AND Empleados.email='laura.garcia@grendi.local';

INSERT INTO Usuarios (nombreUsuario, hashContrasena, activo, fechaAlta, idRol, idEmpleado)
SELECT 'ana', 'anita', True, #11/01/2026#,
       Roles.idRol, Empleados.idEmpleado
FROM Roles, Empleados
WHERE Roles.nombreRol='Responsable de departamento'
  AND Empleados.email='ana.sanchez@grendi.local';

INSERT INTO Usuarios (nombreUsuario, hashContrasena, activo, fechaAlta, idRol, idEmpleado)
SELECT 'marta', 'MaRTaF', True, #11/01/2026#,
       Roles.idRol, Empleados.idEmpleado
FROM Roles, Empleados
WHERE Roles.nombreRol='Responsable de departamento'
  AND Empleados.email='marta.fernandez@grendi.local';

INSERT INTO Usuarios (nombreUsuario, hashContrasena, activo, fechaAlta, idRol, idEmpleado)
SELECT 'pablo', 'pabloG44', True, #11/01/2026#,
       Roles.idRol, Empleados.idEmpleado
FROM Roles, Empleados
WHERE Roles.nombreRol='Responsable de departamento'
  AND Empleados.email='pablo.gomez@grendi.local';

-- TAREAS (responsable + usuario que crea)
INSERT INTO Tareas (titulo, descripcion, fechaCreacion, fechaInicio, fechaVencimiento, estado, idEmpleado, idUsuarioCreador)
SELECT 'Revisar equipos', 'Comprobar el estado de los equipos del aula tecnica',
       #11/02/2026#, #11/03/2026#, #11/20/2026#, 'Pendiente',
       E.idEmpleado, U.idUsuario
FROM Empleados AS E, Usuarios AS U
WHERE E.email='carlos.martinez@grendi.local' AND U.nombreUsuario='laura';

INSERT INTO Tareas (titulo, descripcion, fechaCreacion, fechaInicio, fechaVencimiento, estado, idEmpleado, idUsuarioCreador)
SELECT 'Actualizar software', 'Instalar las actualizaciones aprobadas',
       #11/02/2026#, #11/04/2026#, #11/18/2026#, 'En proceso',
       E.idEmpleado, U.idUsuario
FROM Empleados AS E, Usuarios AS U
WHERE E.email='laura.garcia@grendi.local' AND U.nombreUsuario='laura';

INSERT INTO Tareas (titulo, descripcion, fechaCreacion, fechaInicio, fechaVencimiento, estado, idEmpleado, idUsuarioCreador)
SELECT 'Reparar impresora', 'Diagnosticar y reparar la impresora de recepcion',
       #11/03/2026#, #11/03/2026#, #11/10/2026#, 'Completada',
       E.idEmpleado, U.idUsuario
FROM Empleados AS E, Usuarios AS U
WHERE E.email='javier.lopez@grendi.local' AND U.nombreUsuario='ana';

INSERT INTO Tareas (titulo, descripcion, fechaCreacion, fechaInicio, fechaVencimiento, estado, idEmpleado, idUsuarioCreador)
SELECT 'Revisar instalaciones', 'Inspeccion preventiva de las instalaciones',
       #11/04/2026#, Null, #11/25/2026#, 'Pendiente',
       E.idEmpleado, U.idUsuario
FROM Empleados AS E, Usuarios AS U
WHERE E.email='ana.sanchez@grendi.local' AND U.nombreUsuario='ana';

INSERT INTO Tareas (titulo, descripcion, fechaCreacion, fechaInicio, fechaVencimiento, estado, idEmpleado, idUsuarioCreador)
SELECT 'Gestionar documentacion', 'Revisar y clasificar documentos pendientes',
       #11/04/2026#, #11/05/2026#, #11/15/2026#, 'En proceso',
       E.idEmpleado, U.idUsuario
FROM Empleados AS E, Usuarios AS U
WHERE E.email='marta.fernandez@grendi.local' AND U.nombreUsuario='marta';

INSERT INTO Tareas (titulo, descripcion, fechaCreacion, fechaInicio, fechaVencimiento, estado, idEmpleado, idUsuarioCreador)
SELECT 'Actualizar inventario', 'Actualizar el inventario de material de oficina',
       #11/05/2026#, Null, #11/22/2026#, 'Pendiente',
       E.idEmpleado, U.idUsuario
FROM Empleados AS E, Usuarios AS U
WHERE E.email='pablo.gomez@grendi.local' AND U.nombreUsuario='pablo';

-- INCIDENCIAS: cinco asociadas a tareas y una independiente
INSERT INTO Incidencias (descripcion, fechaRegistro, fechaResolucion, estado, prioridad, idTarea, idUsuarioRegistra)
SELECT 'Error de conexion en un equipo', #11/03/2026#, Null, 'Abierta', 'Alta',
       T.idTarea, U.idUsuario
FROM Tareas AS T, Usuarios AS U
WHERE T.titulo='Revisar equipos' AND U.nombreUsuario='laura';

INSERT INTO Incidencias (descripcion, fechaRegistro, fechaResolucion, estado, prioridad, idTarea, idUsuarioRegistra)
SELECT 'Fallo durante la instalacion', #11/04/2026#, Null, 'En proceso', 'Media',
       T.idTarea, U.idUsuario
FROM Tareas AS T, Usuarios AS U
WHERE T.titulo='Actualizar software' AND U.nombreUsuario='laura';

INSERT INTO Incidencias (descripcion, fechaRegistro, fechaResolucion, estado, prioridad, idTarea, idUsuarioRegistra)
SELECT 'Impresora sin conexion', #11/03/2026#, #11/06/2026#, 'Resuelta', 'Media',
       T.idTarea, U.idUsuario
FROM Tareas AS T, Usuarios AS U
WHERE T.titulo='Reparar impresora' AND U.nombreUsuario='ana';

INSERT INTO Incidencias (descripcion, fechaRegistro, fechaResolucion, estado, prioridad, idTarea, idUsuarioRegistra)
SELECT 'Averia electrica detectada en una zona comun', #11/06/2026#, Null, 'Abierta', 'Alta',
       Null, U.idUsuario
FROM Usuarios AS U
WHERE U.nombreUsuario='ana';

INSERT INTO Incidencias (descripcion, fechaRegistro, fechaResolucion, estado, prioridad, idTarea, idUsuarioRegistra)
SELECT 'Falta documentacion de un expediente', #11/07/2026#, Null, 'En proceso', 'Baja',
       T.idTarea, U.idUsuario
FROM Tareas AS T, Usuarios AS U
WHERE T.titulo='Gestionar documentacion' AND U.nombreUsuario='marta';

-- INDICADORES KPI: dos generales (idDepartamento Null) y tres departamentales
INSERT INTO IndicadoresKPI ( nombre, descripcion, formula, objetivo, unidadMedida, periodicidad, activo, idDepartamento, valorActual, desviacion )
VALUES ('Tareas completadas', 'Porcentaje de tareas finalizadas respecto al total', '(Tareas completadas / Total de tareas) * 100', 90, '%', 'Mensual', True, Null, 85, 5);

INSERT INTO IndicadoresKPI ( nombre, descripcion, formula, objetivo, unidadMedida, periodicidad, activo, idDepartamento, valorActual, desviacion )
VALUES ('Tiempo de resolucion', 'Tiempo medio empleado en resolver incidencias', 'Promedio de horas entre registro y resolucion', 24, 'horas', 'Mensual', True, Null, 52, 28);

INSERT INTO IndicadoresKPI ( nombre, descripcion, formula, objetivo, unidadMedida, periodicidad, activo, valorActual, desviacion, idDepartamento )
SELECT 'Cumplimiento de tareas', 'Porcentaje de tareas finalizadas en plazo', '(Tareas en plazo / Tareas finalizadas) * 100', 85, '%', 'Mensual', True, 70, 15, idDepartamento
FROM Departamentos
WHERE nombre='Produccion';

INSERT INTO IndicadoresKPI ( nombre, descripcion, formula, objetivo, unidadMedida, periodicidad, activo, valorActual, desviacion, idDepartamento )
SELECT 'Resolucion de incidencias', 'Porcentaje de incidencias resueltas', '(Incidencias resueltas / Total incidencias) * 100', 90, '%', 'Mensual', True, 88, 2, idDepartamento
FROM Departamentos
WHERE nombre='Calidad';

INSERT INTO IndicadoresKPI ( nombre, descripcion, formula, objetivo, unidadMedida, periodicidad, activo, valorActual, desviacion, idDepartamento )
SELECT 'Productividad administrativa', 'Seguimiento de tareas administrativas completadas', '(Tareas completadas / Total tareas) * 100', 95, '%', 'Mensual', True, 98, -3, idDepartamento
FROM Departamentos
WHERE nombre='Adm. y Finanzas';
