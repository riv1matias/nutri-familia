# nutri-familia

Plan de comidas de la familia para el celular: el día en orden (qué preparar, llevar y comer), la compra del día, las recetas paso a paso, los productos del Día y la guía del plan.

## Cómo se arma

- `src/app.html`: la app (menú, recetas, compras, productos).
- `src/head.html`: la cabecera, que guarda lo tildado en Firebase para que se vea en todos los celulares.
- `src/login.html`: la pantalla de usuario y contraseña. Queda recordada en cada celular.
- `index.html`: lo que publica GitHub Pages. Se genera con `sh build.sh`; no lo edites a mano.

## Publicar con GitHub Pages

En GitHub: **Settings → Pages → Build and deployment → Source: Deploy from a branch → Branch: `main`, carpeta `/ (root)` → Save**.
Al minuto queda en `https://riv1matias.github.io/nutri-familia/`.

## Activar los datos compartidos (Firebase, gratis)

1. Entrá a <https://console.firebase.google.com> con tu cuenta de Google y creá un proyecto (por ejemplo `nutri-familia`). Google Analytics no hace falta.
2. En el menú: **Build → Realtime Database → Create database**. Elegí la ubicación que ofrezca y **Start in test mode**.
3. En la pestaña **Rules**, reemplazá todo por esto y tocá **Publish**:

   ```json
   {
     "rules": {
       "nutri": { ".read": true, ".write": true }
     }
   }
   ```

4. Copiá la URL que aparece arriba de los datos (algo como `https://nutri-familia-default-rtdb.firebaseio.com`).
5. Pegala en `src/head.html`, en `window.NUTRI_DB_URL = "";`, corré `sh build.sh` y subí los cambios.

Lo guardado son solo casillas tildadas; las de compras de más de 14 días se borran solas.
