# Guía para hacer una sección de "Mi día" en otro Claude

Mi día es una app personal de iPhone: un solo `index.html` (HTML, CSS y JS juntos, sin librerías, sin compilar).
Repositorio público: https://github.com/14022025/mi-dia  (el archivo `index.html` es la app completa; ábrelo para ver cómo se ve y se comporta)
App en línea: https://14022025.github.io/mi-dia/

## Qué debe entregarte el otro Claude
UN solo archivo `.html` con HTML, CSS y JS juntos, sin librerías externas (solo la fuente de abajo), pensado para pantalla de iPhone (390 px de ancho).
- Datos: en `localStorage`, bajo UNA clave propia (por ejemplo `seccion-nombre`). Nada de cuentas ni servicios externos.
- Nada de datos personales escritos dentro del código.
- Todo en español de Colombia, claro y sin tecnicismos.
- Al final, 5 líneas: qué hace y qué datos guarda.

## Marca (obligatorio)
Solo 4 tonos: vino tinto oscuro, negro, blanco y gris neutro. Sin rosados ni transparencias sobre el vino. Tarjetas con sombra suave. Tipografía Bricolage Grotesque.

```html
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,400;12..96,500;12..96,600;12..96,700;12..96,800&display=swap">
```
```css
:root{color-scheme:light;--bg:#FFF;--gris:#F0F0F2;--som:0 7px 16px rgba(0,0,0,.13),0 1px 4px rgba(0,0,0,.1);--ink:#0B0B0C;--med:#68686D;--lin:#E6E6E8;--vino:#4F0916;--hondo:#2E040B;--lado:max(5vw,20px)}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--ink);font:400 15px/1.35 "Bricolage Grotesque",system-ui,sans-serif;-webkit-font-smoothing:antialiased;padding:0 var(--lado) 120px}
button,input,textarea{font:inherit;color:inherit}button{cursor:pointer;border:0;background:none;padding:0}
h1{font-size:39px;line-height:1;letter-spacing:-.042em;font-weight:700;margin:14px 0 0}
h1 b{display:block;color:var(--vino)}            /* título en dos líneas: la segunda en vino */
.sub{color:var(--med);margin-top:11px}
.lista{list-style:none;margin:0;padding:0;display:grid;gap:8px}
.lista li{border-radius:20px;background:#fff;box-shadow:var(--som);padding:13px 16px}   /* tarjeta */
.chips{display:flex;gap:7px;overflow-x:auto;margin-top:20px}
.chips button{flex:none;height:42px;border-radius:21px;padding:0 15px;background:#fff;font-weight:600;box-shadow:var(--som)}
.chips [aria-pressed=true]{background:var(--ink);color:#fff}
.btn{min-height:52px;border-radius:17px;padding:0 18px;background:var(--ink);color:#fff;font-weight:600;font-size:15.5px;display:inline-flex;align-items:center;justify-content:center}
.btn.v{background:var(--vino)}                   /* botón principal en vino */
.vacio{background:#fff;border-radius:26px;padding:22px;text-align:center;box-shadow:var(--som)}
```
Barra de abajo de la app: flotante, negra, redondeada; el botón de la sección activa se pone en vino y muestra su nombre.

## Cómo la monto yo
Cuando me pases el archivo, yo lo convierto en una pestaña nueva de Mi día (botón en la barra de abajo) y le conecto los datos al respaldo de la app. No hace falta que el otro Claude conozca el resto del código.
