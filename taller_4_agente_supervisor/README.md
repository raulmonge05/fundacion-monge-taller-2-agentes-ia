# Taller 4 · Agente supervisor y subagentes

En este taller, una persona escribe una tarea en un chat. El programa envía la misma tarea a tres subagentes en paralelo. Después, un supervisor evalúa las propuestas, puntúa cada una y muestra la elegida junto con el motivo y las otras respuestas.

## Requisitos

- Python 3.10 o superior.
- Conexión a Internet durante la primera instalación.
- Una API key válida de OpenAI con acceso al modelo configurado.

Cada mensaje del chat genera cuatro solicitudes a la API: tres respuestas de subagentes y una evaluación del supervisor. El uso puede generar cargos en el proyecto de API; sigue la indicación del docente sobre qué clave usar.

## Guías por sistema operativo

- [Windows: iniciador de doble clic y método manual de respaldo](INSTRUCCIONES_WINDOWS.md)
- [macOS: configuración de la API key y ejecución desde Terminal](INSTRUCCIONES_MAC.md)
- [Manual de clase de 45 minutos](MANUAL_DE_CLASE.md)

## Inicio rápido

### Windows

Usa el iniciador independiente de Windows que distribuye el docente y guárdalo en la carpeta donde quieres tener el proyecto. Esta versión se entrega separada del repositorio. Al hacer doble clic, descarga `main` si no hay una copia local; después crea `.venv`, instala dependencias, copia `OPENAI_API_KEY` al `.env` y abre el chat. No solicita la clave por teclado.

Si el .bat falla, sigue el respaldo manual de INSTRUCCIONES_WINDOWS.md. El método manual toma la misma variable del `.bat` para crear el `.env` y no necesita activar el entorno de PowerShell.

Para actualizar el código desde `main`, respalda tus personalizaciones y cambia el nombre de la carpeta descargada; el siguiente inicio descargará una copia nueva.

### macOS

Sigue INSTRUCCIONES_MAC.md. Incluye los comandos de Terminal y la forma de pegar la clave real en .env.

Cuando el programa esté abierto, el chat está en [http://127.0.0.1:7860](http://127.0.0.1:7860). Para detenerlo, vuelve a la ventana que lo inició y presiona Ctrl+C o ciérrala.

## API key

Crea una clave en la [página de API keys de OpenAI](https://platform.openai.com/api-keys). OpenAI muestra el valor completo al crearla; si la pierdes, crea una nueva. Consulta las [instrucciones oficiales para administrar API keys](https://help.openai.com/en/articles/4936850-where-do-i-find-my-openai-api-key).

En Windows, el docente configura la clave como variable dentro del `.bat`; el iniciador la copia al `.env` local. El `.bat` con la clave debe tratarse como secreto: no se debe subir a un repositorio público y hay que revocar la clave después del laboratorio. Git excluye `.env` del repositorio.

## Personalizar para la clase

En agente_supervisor.py, modifica solo la sección PERSONALIZA AQUÍ para cambiar:

- MODELO: el modelo compartido por los tres subagentes y el supervisor.
- SUBAGENTES: los nombres y prompts de los tres estilos. Conserva las etiquetas A, B y C.
- CRITERIOS_EVALUACION: la rúbrica de selección.
- PROMPT_DEL_SUPERVISOR: las instrucciones de evaluación.
