# G-RENDI
Sistema de Gestión del Rendimiento Empresarial en Microsoft Access y VBA (TFG DAM).

# G-RENDI — Sistema de Gestión del Rendimiento Empresarial

Proyecto de Fin de Grado (CFGS Desarrollo de Aplicaciones Multiplataforma - DAM).
Aplicación de escritorio desarrollada en **Microsoft Access y VBA** para la gestión centralizada de personal, tareas, incidencias e indicadores KPI en pymes.

## Estructura del Repositorio
* `/bbdd`: Archivo ejecutable de la base de datos (`PILOT.accdb`).
* `/sql`: Scripts SQL de creación de tablas y carga de datos iniciales.
* `/src`: Código fuente VBA exportado de formularios y módulos.
* `/docs`: Manual de instalación/usuario y plantilla Excel de importación masiva.

## Requisitos e Instalación
1. **Requisitos:** Sistema operativo Windows con Microsoft Access (2016, 2019, 2021 o Microsoft 365).
2. Descargar el archivo `PILOT.accdb` de la carpeta `/bbdd`.
3. Al abrirlo por primera vez, pulsar en **"Habilitar contenido"** en la barra de advertencia de seguridad para permitir la ejecución de macros VBA.
4. *(Nota)*: Para acceder a la vista de diseño y código VBA, mantener pulsada la tecla **Shift (Mayús)** mientras se hace doble clic sobre el archivo.

## Credenciales de Prueba

| Rol | Usuario | Contraseña | Permisos |
| :--- | :--- | :--- | :--- |
| **Administrador** | `admin` | `admin123` | Acceso y funcionalidad total (Personal, KPI, Importación Excel, Informes, Tareas e Incidencias) |
| **Responsable Dpto.** | `ana` | `anita` | Consulta y gestión operativa diaria (Personal, Tareas, Incidencias, Informes y KPI) |


