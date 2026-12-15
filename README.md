# ms-hola-nathalyriera-afk

Aplicación Node.js con TypeScript que imprime `hola mundo` en la consola.

Para compilar localmente:

```sh
npm ci
npm run build
node dist/main.js
```

Para construir y ejecutar la imagen Docker:

```sh
docker build -t ms-hola .
docker run --rm ms-hola
```
