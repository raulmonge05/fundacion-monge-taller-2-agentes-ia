# Taller 4 en macOS

## Requisitos

- macOS con Python 3.10 o superior.
- Conexión a Internet en la primera ejecución.
- Una API key válida de OpenAI.

El docente debe confirmar que Python 3.10 o superior está instalado. Si falta, descarga el instalador oficial de [Python.org para macOS](https://www.python.org/downloads/macos/) y complétalo antes del taller.

Cada tarea usa tres solicitudes de los subagentes y una del supervisor; el uso de la API puede generar cargos en el proyecto. Sigue la indicación del docente sobre qué clave usar.

La API key se obtiene en la [página de API keys de OpenAI](https://platform.openai.com/api-keys). Inicia sesión en OpenAI Platform, selecciona el proyecto autorizado y crea una clave secreta. Cópiala cuando se muestre: OpenAI solo enseña el valor completo al crearla. Si la pierdes, crea otra. [Instrucciones oficiales para administrar API keys](https://help.openai.com/en/articles/4936850-where-do-i-find-my-openai-api-key).

Pega la clave real en tu archivo .env. No pegues la contraseña de ChatGPT, texto de ejemplo ni la clave en este chat, en el código o en una captura. .env está excluido de Git.

## Preparar .env

1. En Finder, abre la carpeta taller_4_agente_supervisor.
2. Abre Terminal desde Aplicaciones → Utilidades → Terminal.
3. Escribe cd seguido de un espacio en Terminal, arrastra la carpeta taller_4_agente_supervisor desde Finder hasta Terminal y presiona Enter. Arrastrarla completa la ruta aunque tenga espacios.
4. Si todavía no existe .env, copia la plantilla:

       cp .env.example .env

5. Abre el archivo en TextEdit:

       open -e .env

6. En la línea OPENAI_API_KEY=, pega tu clave real inmediatamente después del signo igual. No uses comillas ni espacios. Guarda el archivo con Command+S y cierra TextEdit.

Si ya tienes un .env con una clave válida en la raíz del repositorio, el programa también puede leerla cuando falta una clave válida en el .env del taller.

## Instalar y ejecutar

En la ventana de Terminal abierta en la carpeta del taller, ejecuta estos comandos, uno por uno:

    python3 -m venv .venv
    source .venv/bin/activate
    python3 -m pip install --disable-pip-version-check -r requirements.txt
    python3 agente_supervisor.py

El navegador debería abrir el chat. Si no se abre, entra a [http://127.0.0.1:7860](http://127.0.0.1:7860). Deja Terminal abierta mientras usas el sistema; para detener el servidor, presiona Control+C en esa ventana.

## Si aparece otro error

- **No encuentra python3:** instala Python 3.10 o superior y vuelve a abrir Terminal.
- **No puede instalar paquetes:** revisa la conexión a Internet o el acceso de la red de la escuela a PyPI.
- **Error de API key o modelo:** pide al docente revisar que la clave sea válida y que su proyecto tenga acceso al modelo configurado.
- **El puerto ya está ocupado:** cierra otra sesión del Taller 4 y vuelve a iniciar.
