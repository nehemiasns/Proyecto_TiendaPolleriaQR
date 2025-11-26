@echo off
setlocal enabledelayedexpansion

REM Script para ejecutar la aplicación Pollería de QR con JavaFX
REM Este script requiere Java 21+ instalado

cd /d "%~dp0"

echo ============================================
echo   Pollería de QR - Sistema de Ventas
echo ============================================
echo.

REM Verificar si Java está instalado
java -version >nul 2>&1
if errorlevel 1 (
    echo Error: Java no está instalado o no está en el PATH
    echo Por favor, instala Java 21 o superior
    pause
    exit /b 1
)

REM Detectar ruta de JavaFX SDK
if exist "C:\javafx-sdk-25\lib" (
    set JAVAFX_LIB=C:\javafx-sdk-25\lib
) else if exist "C:\javafx-sdk-21\lib" (
    set JAVAFX_LIB=C:\javafx-sdk-21\lib
) else if exist "C:\javafx-sdk\lib" (
    set JAVAFX_LIB=C:\javafx-sdk\lib
) else (
    echo Error: No se encontro JavaFX SDK.
    echo Instala JavaFX SDK en C:\javafx-sdk-25\ o en C:\javafx-sdk\
    pause
    exit /b 1
)

echo Usando JavaFX en: !JAVAFX_LIB!
echo.

REM Compilar si es necesario
if not exist "target\Proyecto_TiendaCalzado-1.0-SNAPSHOT.jar" (
    echo Compilando proyecto...
    call mvn clean package -DskipTests
    if errorlevel 1 (
        echo Error al compilar. Verifica el pom.xml
        pause
        exit /b 1
    )
)

echo Iniciando aplicación...
echo.

REM Ejecutar JAR con módulos de JavaFX
java --module-path "!JAVAFX_LIB!" --add-modules javafx.controls,javafx.fxml,javafx.graphics -jar target\Proyecto_TiendaCalzado-1.0-SNAPSHOT.jar

if errorlevel 1 (
    echo.
    echo Error al ejecutar la aplicación.
    pause
)
