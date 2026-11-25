@echo off
setlocal
cd /d "%~dp0"
title Taller 4 - Agente supervisor

echo.
echo ================================================
echo   Taller 4 - Agente supervisor
echo ================================================
echo.

where py >nul 2>&1
if not errorlevel 1 (
    set "PYTHON_LAUNCHER=py -3"
    goto PythonEncontrado
)

where python >nul 2>&1
if not errorlevel 1 (
    set "PYTHON_LAUNCHER=python"
    goto PythonEncontrado
)

echo No se encontro Python 3 en este equipo.
echo Pide al docente que instale Python 3 y vuelva a ejecutar este archivo.
goto Error

:PythonEncontrado
echo Usando Python:
%PYTHON_LAUNCHER% --version
if errorlevel 1 goto ErrorPython
%PYTHON_LAUNCHER% -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 10) else 1)"
if errorlevel 1 goto ErrorVersion

if not exist ".venv\Scripts\python.exe" (
    echo.
    echo Preparando el entorno del taller...
    %PYTHON_LAUNCHER% -m venv .venv
    if errorlevel 1 goto ErrorPython
)

echo.
echo Instalando o verificando dependencias...
".venv\Scripts\python.exe" -m pip install --disable-pip-version-check -r "%~dp0requirements.txt"
if errorlevel 1 goto ErrorDependencias

echo.
echo Configurando la API key...
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0configurar_api_key.ps1" -EnvPath "%~dp0.env" -RepoEnvPath "%~dp0..\.env"
if errorlevel 1 goto ErrorClave

echo.
echo Iniciando el chat. Deja esta ventana abierta mientras usas el taller.
".venv\Scripts\python.exe" "%~dp0agente_supervisor.py"
if errorlevel 1 goto ErrorPrograma

echo.
echo El chat se cerro.
pause
exit /b 0

:ErrorPython
echo.
echo No se pudo preparar el entorno de Python.
goto Error

:ErrorVersion
echo.
echo Se necesita Python 3.10 o superior. Pide ayuda al docente para actualizarlo.
goto Error

:ErrorDependencias
echo.
echo No se pudieron instalar las dependencias. Revisa la conexion a Internet.
goto Error

:ErrorClave
echo.
echo No se pudo guardar la API key. Vuelve a ejecutar este archivo.
goto Error

:ErrorPrograma
echo.
echo El programa se cerro con un error. Comparte este mensaje con el docente.
goto Error

:Error
echo.
pause
exit /b 1
