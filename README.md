# ms-hola-nathalyriera-afk

Servicio HTTP en Python que responde `hola ms-hola` a las solicitudes GET.
El endpoint `/livez` devuelve `ok` para la sonda de Kubernetes.

```powershell
docker build -t ms-hola .
docker run --rm -p 8002:8002 ms-hola
curl http://localhost:8002/
curl http://localhost:8002/hola
```

`/hola` responde `chao`.

GitHub Actions construye `ms-hola:latest` en cada push a `main`; por ahora no
publica la imagen en un registro.
