# Adivinanzas, cine y jeroglíficos

Se sustituyen seis retos del camino sin cambiar sus IDs, posiciones ni rangos.
Los retos revisados usan `contentVersion: 4`; los demás conservan su edición.

| Reto | Actividad | Preguntas |
|---|---|---:|
| 3 | Adivina quién soy | 4 |
| 11 | Lee lo que ves | 3 |
| 15 | Una película, cuatro pistas | 4 |
| 19 | Palabras con doble vida | 4 |
| 26 | La posición es la pista | 3 |
| 29 | Cine: nada es lo que parece | 4 |

`activityLabel` es una etiqueta editorial opcional. Las reglas siguen siendo
`trivia` o `visual`, de modo que los clientes anteriores pueden leer el catálogo
sin incorporar nuevos tipos de juego. Los títulos y las instrucciones también
identifican la actividad cuando el cliente no muestra la etiqueta nueva.

Las medallas existentes conservan su crédito y su edición de origen. No se
modifican los calendarios diarios ni los eventos semanales ya publicados.

Las adivinanzas piden combinar pistas; el cine se reconoce por su argumento,
con títulos regionales agrupados en una misma opción. Los jeroglíficos son
diagramas tipográficos originales con descripciones accesibles que comunican
las mismas pistas. No contienen fotogramas ni reconocimiento de fotografías.

Para regenerar las seis imágenes, ejecutar desde la raíz en macOS:

```sh
CLANG_MODULE_CACHE_PATH=/tmp/palabravo-swift-cache swift Web/scripts/render-rebus-panels.swift
```

El script escribe las copias web y las imágenes incluidas en la aplicación.
La publicación del catálogo y la distribución de la aplicación son pasos
separados del cambio local.
