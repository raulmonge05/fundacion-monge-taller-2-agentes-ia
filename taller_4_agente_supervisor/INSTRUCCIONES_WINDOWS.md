# Taller 4 en Windows

## Requisitos

- Windows 10 u 11.
- Python 3.10 o superior instalado.
- Conexión a Internet en la primera ejecución.
- Una API key válida de OpenAI.

El docente debe confirmar que Python 3.10 o superior ya está instalado. Si falta, descárgalo desde [Python.org para Windows](https://www.python.org/downloads/windows/) antes del taller.

Cada tarea usa tres solicitudes de los subagentes y una del supervisor; el uso de la API puede generar cargos en el proyecto. El docente prepara una clave autorizada para el laboratorio.

El docente configura la clave del laboratorio como la variable `OPENAI_API_KEY` dentro de `Iniciar_Taller_4.bat`. OpenAI muestra el valor completo al crear una clave; si se pierde, hay que crear otra. [Crear o administrar API keys](https://platform.openai.com/api-keys) · [Ayuda oficial](https://help.openai.com/en/articles/4936850-where-do-i-find-my-openai-api-key).

El iniciador no solicita la clave. La toma de la variable del `.bat` y la guarda automáticamente en el `.env` local del proyecto. El archivo `.bat` contiene un secreto: el docente debe entregarlo solo al grupo autorizado, no subirlo a un repositorio público y revocar la clave al terminar el laboratorio.

## Inicio desde un solo archivo

1. Usa el iniciador independiente de Windows que distribuye el docente; la versión actualizada se entrega separada del repositorio. Colócalo en la carpeta donde quieres guardar el proyecto.
2. Haz doble clic. Si aún no hay una copia, descarga la rama `main` del repositorio y la coloca en una subcarpeta junto al `.bat`.
3. El iniciador crea `.venv`, instala las dependencias, copia la variable `OPENAI_API_KEY` del `.bat` al `.env` y abre el chat. No hay que escribir ni enviar la clave.
4. Deja abierta la ventana negra mientras usas el chat.

En siguientes inicios, reutiliza la copia descargada para conservar las personalizaciones de prompts. Para bajar una versión nueva de `main`, respalda los prompts y cambia el nombre de `fundacion-monge-taller-2-agentes-ia-main`; al volver a ejecutar el `.bat`, descargará una copia nueva. La aplicación funciona aunque la ruta tenga espacios. La clave guardada en `.env` queda excluida de Git.

## Respaldo manual si el .bat falla

Este método usa la misma copia descargada y lee la clave del `.bat`; no la solicita ni requiere activar el entorno virtual.

1. Si el `.bat` falló antes de descargar el proyecto, descarga el [ZIP de la rama main](https://github.com/raulmonge05/fundacion-monge-taller-2-agentes-ia/archive/refs/heads/main.zip) y extráelo junto al `.bat`. Abre `fundacion-monge-taller-2-agentes-ia-main\taller_4_agente_supervisor`. En la barra de dirección del Explorador, escribe `powershell` y presiona Enter.
2. Copia la variable del `.bat` al `.env` con este bloque. Si guardaste el `.bat` dentro de la carpeta del taller, cambia la primera ruta por `Get-Content .\Iniciar_Taller_4.bat`.

       $apiKey = $null
       foreach ($line in Get-Content ..\..\Iniciar_Taller_4.bat) {
           if ($line -match '^set "OPENAI_API_KEY=(.+)"$') {
               $apiKey = $Matches[1]
               break
           }
       }
       if ([string]::IsNullOrWhiteSpace($apiKey)) { throw "No se encontró OPENAI_API_KEY en el .bat." }
       $envPath = Join-Path $PWD ".env"
       $lines = @()
       if (Test-Path -LiteralPath $envPath) {
           $lines = @(Get-Content -LiteralPath $envPath | Where-Object { $_ -notmatch '^\s*(?:export\s+)?OPENAI_API_KEY\s*=' })
       }
       $lines += "OPENAI_API_KEY=$apiKey"
       $encoding = New-Object System.Text.UTF8Encoding -ArgumentList $false
       [System.IO.File]::WriteAllText($envPath, [string]::Join([Environment]::NewLine, $lines) + [Environment]::NewLine, $encoding)
       Remove-Variable apiKey

3. Crea el entorno virtual:

       py -3 -m venv .venv

   Si PowerShell dice que no reconoce py, usa:

       python -m venv .venv

4. Instala las dependencias:

       .\.venv\Scripts\python.exe -m pip install --disable-pip-version-check -r .\requirements.txt

5. Inicia el chat:

       .\.venv\Scripts\python.exe .\agente_supervisor.py

6. Si el navegador no se abre automáticamente, entra a [http://127.0.0.1:7860](http://127.0.0.1:7860). Deja PowerShell abierto; para detener el servidor, vuelve a esa ventana y presiona Ctrl+C.

El respaldo usa directamente Python dentro de `.venv`; por eso no requiere ejecutar `Activate.ps1` ni cambiar la política de PowerShell. El bloque obtiene la clave del `.bat` sin mostrarla ni solicitarla.

## Si aparece otro error

- **No encuentra Python:** instala Python 3.10 o superior y vuelve a abrir el iniciador.
- **No puede instalar paquetes:** revisa la conexión a Internet o el acceso de la red de la escuela a PyPI.
- **Error de API key o modelo:** confirma que la variable esté configurada al inicio de `Iniciar_Taller_4.bat` y que el proyecto de API tenga acceso al modelo.
- **El puerto ya está ocupado:** cierra otra ventana del Taller 4 y vuelve a iniciar.
