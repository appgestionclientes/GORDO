# Escalar al Gordo

Juego de plataformas vertical e infinito. Trepas por el gordo desde la sudadera hasta el pelo, después por un pinball millonario y luego sigues subiendo: Internet, el cielo, la luna, las estrellas y galaxias sin fin. Tiene ranking de alturas con el nombre de cada jugador.

## Archivos

- `index.html`: el juego entero.
- `gordo.jpg`: la foto del gigante (súbela también).
- `config.js`: los datos del ranking online. Si los dejas vacíos, el ranking es local.
- `supabase.sql`: crea la tabla del ranking en Supabase.

## 1. Subirlo a GitHub Pages

1. Entra en github.com y crea un repositorio nuevo **público** llamado `escalar-al-gordo`.
2. Pulsa **Add file → Upload files** y arrastra `index.html`, `gordo.jpg`, `config.js`, `supabase.sql` y `README.md`. Luego pulsa **Commit changes**.
3. Ve a **Settings → Pages**. En *Branch* elige `main` y la carpeta `/ (root)`, y pulsa **Save**.
4. En 1 o 2 minutos el juego estará en `https://TU-USUARIO.github.io/escalar-al-gordo/`.

## 2. Activar el ranking global (gratis, unos 5 minutos)

GitHub Pages solo sirve archivos y no puede guardar puntuaciones, así que el ranking se guarda en Supabase, que es gratis.

1. Crea una cuenta en supabase.com y después un proyecto nuevo (*New project*).
2. En el proyecto, abre **SQL Editor → New query**, pega el contenido de `supabase.sql` y pulsa **Run**.
3. Ve a **Project Settings → API** y copia la **Project URL** y la clave **anon public**.
4. Pégalas en `config.js` en GitHub (abre el archivo y pulsa el lápiz para editarlo):

```js
window.GORDO_CONFIG = {
  SUPABASE_URL: 'https://xxxx.supabase.co',
  SUPABASE_ANON_KEY: 'eyJ...'
};
```

5. Guarda con **Commit changes**. Desde ese momento, todos los que jueguen saldrán en el ranking, y sus récords se verán como líneas naranjas dentro del juego.

La clave *anon* puede estar en público: está pensada para eso, y la tabla solo deja leer marcas y subirlas o mejorarlas. Ten en cuenta que no hay sistema antitrampas, así que alguien que sepa programar podría subir una marca falsa.

## Controles

- **A / D** o **flechas**: moverte. También funcionan en el aire.
- **Espacio**: mantén para cargar el salto y suelta para saltar. Un toque corto es un saltito.
- **T**: tienda. **R**: ranking.
- En el móvil se usan los botones de la pantalla.
