@echo off
REM Define el nombre del ejecutable
set EXEC_NAME=AppGestion

REM Define las rutas de los directorios
REM Ya no usamos SOURCE_DIR, solo INCLUDE_DIR
set INCLUDE_DIR=include

REM ----------------------------------------------------
REM 1. Define todos los archivos de clases usando el path fijo "src/"
set CLASS_SOURCES=src/Articulo.cpp src/Proveedor.cpp src/Empleado.cpp src/Pedido.cpp src/GestionApp.cpp

REM 2. Define el archivo main.cpp que está en la RAIZ
set MAIN_SOURCE=main.cpp

REM 3. Combina todas las fuentes
set ALL_SOURCES=%CLASS_SOURCES% %MAIN_SOURCE%

REM ----------------------------------------------------
REM Comando de Compilación:
REM -I%INCLUDE_DIR%: Busca headers en la carpeta include/
g++ -std=c++17 -I%INCLUDE_DIR% %ALL_SOURCES% -o %EXEC_NAME%.exe

REM ----------------------------------------------------
REM Verifica si la compilación fue exitosa
if %errorlevel% equ 0 (
    echo.
    echo =======================================
    echo Compilacion y Enlace exitosos.
    echo =======================================
    echo.
    REM Ejecuta la aplicación
    %EXEC_NAME%.exe
) else (
    echo.
    echo ERROR: Fallo durante la compilacion.
)

pause