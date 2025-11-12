@echo off
echo ================================
echo Deteniendo Sistema de Control de Turnos
echo ================================
echo.

echo Deteniendo servicios...
docker-compose down

echo.
echo ¿Desea eliminar también los datos de la base de datos? (y/n)
set /p respuesta=

if /i "%respuesta%"=="y" (
    echo Eliminando volúmenes...
    docker-compose down -v
    echo Datos de la base de datos eliminados.
) else (
    echo Los datos de la base de datos se conservarán para la próxima ejecución.
)

echo.
echo Servicios detenidos.
pause