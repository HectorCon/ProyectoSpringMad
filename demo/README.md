# Sistema de Control de Turnos

Este proyecto es una aplicación Spring Boot para gestión de turnos médicos con base de datos SQL Server.

## Estructura del Proyecto

- **Aplicación Spring Boot**: API REST para gestión de turnos
- **Base de datos**: SQL Server 2022
- **Containerización**: Docker y Docker Compose

## Entidades del Sistema

- **Pacientes**: Información de los pacientes
- **Doctores**: Profesionales médicos con sus especialidades
- **Servicios**: Tipos de consultas y procedimientos
- **Turnos**: Citas programadas entre pacientes y doctores
- **Horarios de Atención**: Horarios disponibles de cada doctor
- **Tipos de Turno**: Clasificación de turnos (Urgente, Normal, etc.)

## Requisitos

- Docker Desktop
- Docker Compose

## Configuración y Ejecución

### 1. Clonar el repositorio
```bash
cd demo
```

### 2. Construir y ejecutar con Docker Compose
```bash
docker-compose up --build
```

Este comando:
- Levanta SQL Server en el puerto 1433
- Construye la imagen de la aplicación Spring Boot
- Ejecuta la aplicación en el puerto 8080
- Inicializa la base de datos con datos de ejemplo

### 3. Verificar que todo funcione

Una vez que los contenedores estén ejecutándose, puedes probar los siguientes endpoints:

- **Health Check**: http://localhost:8080/api/health
- **Listar Turnos**: http://localhost:8080/api/turnos
- **Listar Pacientes**: http://localhost:8080/api/pacientes
- **Listar Doctores**: http://localhost:8080/api/doctores
- **Listar Servicios**: http://localhost:8080/api/servicios

## API Endpoints

### Endpoints principales:
- `GET /api/health` - Estado de la aplicación
- `GET /api/turnos` - Listar todos los turnos
- `GET /api/pacientes` - Listar todos los pacientes
- `GET /api/doctores` - Listar todos los doctores
- `GET /api/servicios` - Listar todos los servicios
- `GET /api/turnos/paciente/{id}` - Turnos por paciente
- `GET /api/turnos/doctor/{id}` - Turnos por doctor

## Base de Datos

### Configuración SQL Server:
- **Host**: localhost (o sqlserver desde la aplicación)
- **Puerto**: 1433
- **Usuario**: sa
- **Password**: TuFuerte@Cl4ve
- **Base de datos**: turnos_db

### Datos de Prueba

El sistema incluye datos de ejemplo:
- 8 doctores de diferentes especialidades
- 10 pacientes
- 8 servicios médicos
- 10 turnos de ejemplo
- Horarios de atención configurados
- 5 tipos de turno

## Detener los Servicios

```bash
docker-compose down
```

Para eliminar también los volúmenes (datos de la base de datos):
```bash
docker-compose down -v
```

## Estructura de Archivos

```
demo/
├── docker-compose.yml          # Configuración de Docker Compose
├── Dockerfile                  # Imagen de la aplicación Spring Boot
├── src/
│   ├── main/
│   │   ├── java/com/proyecto/demo/
│   │   │   ├── entity/         # Entidades JPA
│   │   │   ├── repository/     # Repositorios Spring Data
│   │   │   ├── controller/     # Controladores REST
│   │   │   └── DemoApplication.java
│   │   └── resources/
│   │       ├── application.properties  # Configuración de la aplicación
│   │       └── data.sql               # Datos de inicialización
│   └── test/
└── pom.xml                    # Dependencias Maven
```

## Logs y Depuración

Ver logs de la aplicación:
```bash
docker-compose logs spring-app
```

Ver logs de SQL Server:
```bash
docker-compose logs sqlserver
```

Ver logs en tiempo real:
```bash
docker-compose logs -f
```