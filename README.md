# Wired Brain Apps — Trabajo Autónomo P2

Implementación de una arquitectura de microservicios containerizada para gestionar productos y stock de una cafetería. El proyecto integra Java Spring Boot, Go, ASP.NET Core, PostgreSQL, Prometheus y Docker Compose.

## Arquitectura

Los cuatro componentes funcionales principales son:

| Componente | Responsabilidad | Tecnología | Puerto local |
|---|---|---|---|
| `web` | Interfaz y composición de datos | ASP.NET Core 8 | 8080 |
| `products-api` | Consulta del catálogo | Spring Boot 2.4 / Java 11 | 8081 |
| `stock-api` | Consulta y actualización de inventario | Go | 8082 |
| `products-db` | Persistencia de productos y stock | PostgreSQL | Solo interno |

Prometheus funciona como componente de infraestructura de monitoreo en el puerto 9090. La base de datos no publica su puerto al host y permanece aislada en la red interna `backend`.

## Requisitos

- Docker Desktop en ejecución.
- Docker Compose v2.
- Puertos 8080, 8081, 8082 y 9090 disponibles.

## Preparación en Windows

Los secretos reales no se guardan en Git. Desde PowerShell, en la raíz del proyecto, ejecutar:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

Este comando crea las copias locales:

```text
secrets/db_password.txt
secrets/application.properties
```

Para una implementación real se deben reemplazar los valores de ejemplo por una contraseña segura antes de construir los contenedores.

## Despliegue

Validar la configuración:

```powershell
docker compose config
```

Construir e iniciar:

```powershell
docker compose up --build -d
```

Consultar el estado:

```powershell
docker compose ps
```

Visualizar logs:

```powershell
docker compose logs -f
```

## URLs de verificación

| Recurso | URL |
|---|---|
| Interfaz web | http://localhost:8080 |
| Products API | http://localhost:8081/products |
| Swagger Products | http://localhost:8081/swagger-ui.html |
| Stock del producto 1 | http://localhost:8082/stock/1 |
| Métricas Products | http://localhost:8081/actuator/prometheus |
| Métricas Stock | http://localhost:8082/metrics |
| Prometheus | http://localhost:9090/targets |

## Pruebas desde PowerShell

Consultar productos:

```powershell
Invoke-RestMethod http://localhost:8081/products
```

Consultar stock:

```powershell
Invoke-RestMethod http://localhost:8082/stock/1
```

Actualizar el stock a 650 unidades:

```powershell
Invoke-RestMethod -Method Put -Uri http://localhost:8082/stock/1 -ContentType "application/json" -Body '{"stock":650}'
```

Comprobar nuevamente:

```powershell
Invoke-RestMethod http://localhost:8082/stock/1
```

## Decisiones de despliegue

- `depends_on` con `service_healthy` evita iniciar APIs antes de PostgreSQL.
- Los `healthcheck` permiten comprobar la disponibilidad real de cada componente.
- `restart: unless-stopped` mejora la recuperación ante fallas transitorias.
- `products-data` y `prometheus-data` conservan información entre reinicios.
- Las redes separadas limitan el acceso directo a la base de datos.
- Los secretos locales se montan como archivos de solo lectura y están excluidos de Git.
- Prometheus recopila métricas de las tres aplicaciones cada 15 segundos.

## Detener el sistema

Detener contenedores conservando los datos:

```powershell
docker compose down
```

Eliminar también los volúmenes persistentes y reiniciar los datos iniciales:

```powershell
docker compose down -v
```

El segundo comando elimina datos locales. Debe utilizarse solamente cuando se quiera reiniciar completamente la práctica.

## Evidencias sugeridas

1. `docker compose config` sin errores.
2. Construcción de las imágenes.
3. `docker compose ps` con servicios saludables.
4. Interfaz web con productos y stock.
5. Respuesta de Products API.
6. Respuesta de Stock API.
7. Actualización de stock mediante PUT.
8. Prometheus mostrando targets activos.
9. Métricas de Products API.
10. Logs integrados de Docker Compose.

## Integrantes

- Gustavo Acosta
- Saulo Caceres
