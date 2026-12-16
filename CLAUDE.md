# Mi día — instrucciones para Claude

App personal para iPhone. Español de Colombia, claro y sin tecnicismos.

## Qué es esto
- **App propia en GitHub Pages**, NO un artefacto de Claude: sin barra de Claude, con ícono propio, instalable desde Safari ("Añadir a pantalla de inicio").
- Datos solo en el teléfono (localStorage). No usa Gmail/Calendar de Claude.
- Enlace: https://14022025.github.io/mi-dia/
- Repo: https://github.com/14022025/mi-dia
- `para-claude/mi-dia.html` es la versión para instalar como artefacto dentro de Claude (otra forma de la misma app). Si cambias `index.html`, avísame si esa versión quedó desactualizada.

## Archivos
- `index.html`: toda la app (HTML, CSS y JS en un solo archivo).
- `manifest.webmanifest`, `sw.js`, `icono-*.png`: instalación y modo sin conexión.
- `sw.js`: si cambias archivos que se guardan en caché, cambia el nombre de caché `C` para que el iPhone se actualice.
- `.nojekyll`: no borrar.

## Diseño
Cuatro tonos: vino tinto oscuro, negro, blanco y gris neutro. Sin rosados ni transparencias sobre el vino. Tarjetas con sombra suave. Tipografía Bricolage Grotesque.

## Cómo trabajar
1. Hazlo todo de principio a fin. Pregunta solo si necesitas un permiso o hay una decisión que es mía.
2. Si te doy un archivo hecho, no lo cambies ni lo reescribas más de lo pedido.
3. Publica en la rama indicada y comprueba que el enlace de GitHub Pages quedó en línea.
4. Al final dime: el enlace, los pasos para ponerla en el iPhone, y **qué no pudiste verificar**.
5. No crees pull requests ni mezcles a `main` sin que lo pida.
