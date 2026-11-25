# Taller 4 · Agente supervisor y subagentes

En este taller, una persona escribe una tarea en un chat. El programa envía esa misma tarea a tres subagentes en paralelo. Después, un supervisor compara las respuestas con una rúbrica, asigna puntajes y elige una. El chat muestra la respuesta elegida, la evaluación y las tres propuestas.

## Archivos

- `agente_supervisor.py`: aplicación completa, organizada por secciones. Los prompts, criterios y nombres para personalizar están al inicio.
- `MANUAL_DE_CLASE.md`: preparación y guía para facilitar una clase de 45 minutos.
- `.env.example`: plantilla para la API key. Crea tu propio `.env`; no lo subas al repositorio.
- `requirements.txt`: dependencias necesarias.

## Inicio rápido en Windows

Con Python 3.10 o superior instalado, haz doble clic en Iniciar_Taller_4.bat. La primera vez instala lo necesario y configura la API key; después abre el chat en el navegador.

## Preparación manual (macOS, Linux o docentes)

Abre esta carpeta en Visual Studio Code y crea un entorno virtual:

```bash
python -m venv .venv
```

Actívalo según tu sistema:

**macOS o Linux**

```bash
source .venv/bin/activate
```

**Windows PowerShell**

```powershell
.\.venv\Scripts\Activate.ps1
```

Si PowerShell dice que la ejecución de scripts está deshabilitada, permite la activación solo en esa terminal y vuelve a activarlo:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
.\.venv\Scripts\Activate.ps1
```

Instala las dependencias:

```bash
python -m pip install -r requirements.txt
```

Copia `.env.example` como `.env` y agrega una API key válida después de `OPENAI_API_KEY=`. En PowerShell:

```powershell
Copy-Item .env.example .env
```

En macOS o Linux:

```bash
cp .env.example .env
```

Si ya tienes un `.env` en la raíz del repositorio, el programa lo usa como alternativa cuando no existe uno dentro de esta carpeta.

## Detalles del iniciador de Windows

Si Python 3 ya está instalado, puedes iniciar el taller haciendo doble clic en Iniciar_Taller_4.bat. El archivo crea el entorno virtual si hace falta, instala las dependencias, prepara el .env y abre el chat en el navegador. Si no encuentra una API key en el .env del taller ni en el de la raíz, la pedirá de forma oculta y la guardará en el .env del taller.

La primera ejecución necesita conexión a Internet para instalar las dependencias. Deja abierta la ventana negra mientras usas el chat; al cerrarla, el servidor se detiene. La API key se guarda como texto en .env, que Git excluye del repositorio.

## Ejecutar

Desde esta carpeta, con el entorno virtual activo:

```bash
python agente_supervisor.py
```

El chat se abre en [http://127.0.0.1:7860](http://127.0.0.1:7860). Escribe una tarea o selecciona uno de los ejemplos. La terminal muestra cuándo termina cada subagente y cuándo el supervisor hace su evaluación.

## Personalizar para la clase

En `agente_supervisor.py`, modifica solo la sección **1. PERSONALIZA AQUÍ** para cambiar:

- `MODELO`: el modelo de OpenAI usado por los cuatro agentes.
- `SUBAGENTES`: los nombres y prompts de los tres estilos.
- `CRITERIOS_EVALUACION`: la rúbrica que usa el supervisor.
- `PROMPT_DEL_SUPERVISOR`: las instrucciones para comparar y elegir.

El mensaje que se envía por el chat es la tarea compartida por los tres subagentes. Cambia sus nombres y prompts, pero conserva las etiquetas A, B y C. El código valida que el supervisor devuelva puntajes de 1 a 5 y que el ganador tenga el puntaje más alto.

Cada tarea genera cuatro solicitudes al modelo: tres propuestas en paralelo y una evaluación. Usa una API key autorizada y tareas de ejemplo; no compartas secretos ni datos privados.
