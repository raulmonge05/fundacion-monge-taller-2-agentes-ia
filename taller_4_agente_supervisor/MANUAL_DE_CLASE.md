# Manual de clase · Agente supervisor con tres subagentes

## Propósito

El taller continúa el trabajo con agentes de los talleres anteriores. Ahora la persona escribe una tarea en un chat; tres subagentes reciben exactamente la misma tarea y trabajan al mismo tiempo. Un supervisor evalúa las tres propuestas con una rúbrica, elige una y muestra la selección y la comparación en el chat.

Al terminar, cada estudiante podrá:

1. Describir el flujo entre chat, supervisor y subagentes.
2. Explicar por qué los tres subagentes reciben la misma tarea.
3. Reconocer qué significa ejecutar solicitudes en paralelo.
4. Cambiar prompts y observar cómo cambia cada respuesta.
5. Ajustar los criterios de evaluación y conversar sobre la decisión del supervisor.

## Preparación del docente

En Windows, usa el iniciador independiente que distribuye el docente. Colócalo en la carpeta de trabajo y haz doble clic. Si el proyecto no existe allí, descarga la rama `main`; después prepara el entorno, instala dependencias y copia `OPENAI_API_KEY` al `.env` local sin solicitarla.

Entrega a cada estudiante [INSTRUCCIONES_WINDOWS.md](INSTRUCCIONES_WINDOWS.md) o [INSTRUCCIONES_MAC.md](INSTRUCCIONES_MAC.md), según su computadora. La guía de Windows explica el inicio de un solo archivo y el respaldo manual.

1. Confirma que cada computadora tiene Python y Visual Studio Code.
2. Abre la carpeta `taller_4_agente_supervisor`.
3. Crea un entorno virtual, actívalo e instala `requirements.txt`, siguiendo el `README.md`.
4. En Windows, confirma que `OPENAI_API_KEY` está configurada en el `.bat`; el iniciador la copia al `.env` local. En macOS, configura la clave en el `.env` siguiendo INSTRUCCIONES_MAC.md.
5. Ejecuta `python agente_supervisor.py` y prueba una tarea antes de la clase.
6. Prepara una segunda tarea para comparar resultados después de personalizar los prompts.

Cada sesión conserva en memoria los últimos tres turnos: el chat general, cada subagente por separado y el supervisor. Los recuerdos desaparecen al limpiar el chat o recargar la página. Los cuatro procesos de IA pueden solicitar calculadora, conteo de palabras o consulta de hora local; si usan herramientas, habrá llamadas adicionales a la API.

Si PowerShell bloquea la activación, ejecuta `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force` en esa terminal y después `.\.venv\Scripts\Activate.ps1`. El permiso dura solo mientras esa terminal siga abierta.

## Guion de 45 minutos

| Minutos | Actividad | Guía para enseñar |
|---|---|---|
| 0–5 | Conectar con lo anterior | Pregunta qué aportaba cada agente del Taller 3. Presenta el nuevo paso: alguien compara y elige. |
| 5–10 | Enviar una tarea | Abre el chat, usa una tarea de ejemplo y observa el resultado final. |
| 10–18 | Identificar los tres subagentes | Lee sus nombres y prompts en `SUBAGENTES`. Confirma que los tres recibieron la misma tarea, aunque cada uno responde con un enfoque diferente. |
| 18–25 | Observar el paralelismo | Mira los mensajes de la terminal. Los tres pueden terminar en distinto orden; el programa conserva las etiquetas A, B y C. |
| 25–32 | Leer evaluación y memoria | Identifica el ganador, los puntajes y el motivo. Envía una continuación como “hazlo más breve” y observa cómo usa el contexto anterior. |
| 32–40 | Personalizar | Cambia un prompt de subagente o un criterio de evaluación. Envía la misma tarea y compara qué cambió. |
| 40–45 | Cierre | Cada estudiante explica qué prompt o criterio cambió y cómo afectó la selección. |

## Paso a paso del programa

### 1. El chat recibe una tarea

La persona escribe una instrucción, por ejemplo: “Propón una actividad para que un grupo se conozca mejor”. El texto se convierte en la tarea compartida.

### 2. Los subagentes responden en paralelo

`ejecutar_subagentes` entrega la misma tarea a Creativo, Analítico y Práctico. Cada uno usa su prompt en `SUBAGENTES`. `ThreadPoolExecutor` coordina las tres solicitudes a la vez.

### 3. El supervisor compara las propuestas

`evaluar_respuestas` entrega al supervisor la tarea y las respuestas con etiquetas A, B y C. Aplica `CRITERIOS_EVALUACION`, devuelve un puntaje de 1 a 5 para cada propuesta, una etiqueta ganadora y un motivo breve.

### 4. El chat muestra el resultado

El programa relaciona la etiqueta ganadora con su nombre, muestra la propuesta elegida, los puntajes, el motivo y las respuestas comparadas.

### 5. La memoria conecta los turnos

`gr.State` guarda el estado de esta sesión en la aplicación. El chat general conserva la tarea y la respuesta elegida; cada subagente conserva sus propias tareas y propuestas; el supervisor conserva tareas, ganadores, puntajes y motivos. Cada lista se limita a los últimos tres turnos. Al limpiar el chat, `limpiar_memoria` reinicia esas listas. Una recarga también inicia una sesión vacía.

Cuando llega una continuación, el programa entrega el contexto general y la memoria personal de cada subagente junto con la tarea nueva. El supervisor recibe el contexto general y sus evaluaciones previas, pero debe puntuar solo las respuestas actuales.

### 6. Los agentes llaman herramientas cuando las necesitan

`HERRAMIENTAS` describe las funciones disponibles y sus argumentos: `calculadora`, `contar_palabras` y `consultar_hora_local`. Los tres subagentes y el supervisor reciben esas definiciones. Si el modelo devuelve una llamada, `solicitar_con_herramientas` ejecuta la función local, devuelve el resultado a la API usando el mismo `call_id` y solicita la respuesta final. El programa no ejecuta comandos que el modelo invente; solo despacha las funciones registradas.

## Personalización para estudiantes

En `agente_supervisor.py`, comienza con la sección **1. PERSONALIZA AQUÍ** para cambiar:

- Cambia `nombre` para identificar al subagente.
- Cambia `prompt` para modificar su enfoque o estilo.
- Cambia `CRITERIOS_EVALUACION` para definir qué significa una buena respuesta.
- Cambia `PROMPT_DEL_SUPERVISOR` para explicar cómo comparar y desempatar.
- Cambia `MODELO` si el docente solicita usar otro modelo disponible.
- Cambia `TURNOS_DE_MEMORIA` para ajustar cuántos turnos conserva cada sesión.

La sección **2. HERRAMIENTAS QUE LOS AGENTES PUEDEN SOLICITAR** describe el nombre y los argumentos de cada función. Las funciones de Python que ejecutan las herramientas están en `ejecutar_herramienta`.

Haz un cambio a la vez. Por ejemplo, conserva la tarea y la rúbrica, pero modifica el prompt de Práctico. Luego vuelve a enviarla y compara su respuesta con la ejecución anterior.

## Preguntas para conversar

- ¿Qué parte de la tarea fue idéntica para los tres subagentes?
- ¿Qué cambió entre las propuestas y qué prompt lo explica?
- ¿Qué criterios parecieron influir más en el resultado?
- ¿La respuesta con mayor puntaje fue la mejor para la tarea? ¿Por qué?
- ¿Qué cambiarías en la rúbrica para obtener otra selección?

## Problemas comunes

- **Falta `OPENAI_API_KEY` en Windows:** confirma la variable al inicio de `Iniciar_Taller_4.bat` y vuelve a ejecutar el iniciador para copiarla al `.env` local.
- **PowerShell bloquea `Activate.ps1`:** ejecuta en esa terminal `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force` y vuelve a activar el entorno.
- **No encuentra `gradio`, `dotenv` u `openai`:** activa el entorno virtual de esta carpeta y ejecuta `python -m pip install -r requirements.txt`.
- **Error de autenticación o acceso al modelo:** pide al docente revisar que la API key sea válida y tenga acceso al modelo configurado.
- **Error de evaluación:** el programa solicita al supervisor una respuesta con esquema JSON estricto. Si la terminal indica que la evaluación quedó incompleta, vuelve a intentarlo; si el error continúa, revisa que el modelo esté disponible para la API key y conserva las claves `ganador`, `puntajes` y `motivo`.
- **El supervisor elige otra propuesta al repetir:** las respuestas de los modelos pueden variar. Conversa sobre los criterios y vuelve a ejecutar.

## Cuidado de la API key y los datos

En Windows, la clave se incluye temporalmente como variable del `.bat` y se copia a `.env`; trata ese `.bat` como secreto y revoca la clave al terminar el laboratorio. `.env` está excluido de Git. Usa tareas ficticias y no incluyas contraseñas ni información privada de estudiantes.
