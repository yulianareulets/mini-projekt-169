# NGINX web server with Docker

A custom Docker image with NGINX that serves a small website. It starts with one command and runs on port 8080.

School project from module 169 of my IT apprenticeship.

## Getting started

You need Docker with Docker Compose.

```bash
git clone https://github.com/yulianareulets/mini-projekt-169.git
cd mini-projekt-169
docker compose up -d --build
```

Then open <http://localhost:8080>. Stop it with `docker compose down`.

## How it works

```mermaid
flowchart LR
    B[Browser] -->|Port 8080| C[Container: NGINX]
    W[website/] -->|read-only| C
    C -->|writes| L[logs/]
```

| File | Purpose |
|---|---|
| `Dockerfile` | Builds the image from `nginx:alpine` and copies the website into it |
| `docker-compose.yml` | Starts the container and sets the port and folders |
| `website/` | HTML and CSS; changes show up without a new build |
| `logs/` | NGINX access and error logs |
| `.github/workflows/test.yml` | Starts the container on every push and checks that the website responds |

## Design choices

- **`nginx:alpine`** instead of the standard image, because it is much smaller.
- **Website mounted read-only**, so the container cannot change the files.
- **Health check**, so Docker reports when the web server stops responding.
