@echo off
echo ================================
echo Sistema de Control de Turnos
echo ================================
echo.

echo Iniciando servicios...
echo.

echo 1. Construyendo y levantando servicios con Docker Compose...
docker-compose up --build -d

echo.
echo 2. Esperando que los servicios estén listos...
timeout /t 30

echo.
echo 3. Verificando estado de los servicios...
docker-compose ps

echo.
echo ================================
echo Servicios disponibles:
echo ================================
echo - Aplicacion Spring Boot: http://localhost:8080
echo - Health Check: http://localhost:8080/api/health
echo - API Turnos: http://localhost:8080/api/turnos
echo - SQL Server: localhost:1433
echo   Usuario: sa
echo   Password: TuFuerte@Cl4ve
echo   Base de datos: turnos_db
echo.

echo Para detener los servicios ejecute: docker-compose down
echo Para ver logs: docker-compose logs -f
echo.

pause