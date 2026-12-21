# CodeAlpha DevOps — Task 4: Web Server using Docker

A containerized Nginx web server built following Docker production best practices: minimal Alpine image, non-root execution, read-only root filesystem support, and automated health checks.

## Preview

![Nginx Web Server in Docker](assets/preview.png)

## Project Structure

```text
.
├── Dockerfile          # Alpine Nginx image, non-root user, HEALTHCHECK
├── docker-compose.yml  # Port mapping, read-only rootfs, tmpfs, resource limits
├── nginx.conf          # Custom Nginx config on port 8080 with /health endpoint
├── html/
│   └── index.html      # Static web page
├── assets/
│   └── preview.png     # Browser preview screenshot
├── .dockerignore       # Excludes non-runtime files from build context
└── README.md
```

## Quick Start

### Option A: Using Docker CLI
```bash
# 1. Build the image
docker build -t codealpha-webserver:1.0 .

# 2. Run the container in detached mode
docker run -d --name codealpha-nginx -p 8080:8080 codealpha-webserver:1.0

# 3. Verify in browser or curl
curl http://localhost:8080
curl http://localhost:8080/health
```

### Option B: Using Docker Compose
```bash
docker compose up -d --build
```

## Container Lifecycle Commands

| Action | Command |
| :--- | :--- |
| List running containers | `docker ps` |
| List all containers (including stopped) | `docker ps -a` |
| View live logs | `docker logs -f codealpha-nginx` |
| Open a shell inside container | `docker exec -it codealpha-nginx sh` |
| Stop container | `docker stop codealpha-nginx` |
| Start stopped container | `docker start codealpha-nginx` |
| Remove container | `docker rm -f codealpha-nginx` |
| Remove image | `docker rmi codealpha-webserver:1.0` |

## Health Monitoring & Troubleshooting

1. **Check health status** (wait ~30s after startup for the first `HEALTHCHECK`):
   ```bash
   docker ps
   docker inspect --format='{{json .State.Health}}' codealpha-nginx
   ```
2. **Monitor CPU & memory usage:**
   ```bash
   docker stats codealpha-nginx
   ```
3. **Validate Nginx config inside the container:**
   ```bash
   docker exec codealpha-nginx nginx -t
   ```
4. **If the container fails to start:**
   ```bash
   docker logs codealpha-nginx
   ```

## Best Practices Applied
- **Minimal Base Image:** `nginx:1.27-alpine` keeps image size small and reduces attack surface.
- **Non-Root User:** Runs as `nginx` on unprivileged port `8080`.
- **Read-Only Root Filesystem:** Configured in `docker-compose.yml` with `tmpfs` mounts for `/tmp` and `/var/cache/nginx`.
- **Health Monitoring:** Built-in `HEALTHCHECK` polling `/health` every 30s.
- **Clean Build Context:** `.dockerignore` prevents unnecessary files from being copied into the image.
