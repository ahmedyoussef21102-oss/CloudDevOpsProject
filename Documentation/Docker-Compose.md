# Docker Compose Deployment

## 1. Overview

The iVolve application is deployed locally using Docker Compose.
It consists of three application services and one database.

## 2. Architecture

```text
Browser
   |
   | HTTP :3000
   v
Frontend (Node.js / Express)
   |
   +------> Auth Service (Python / Flask :5000)
   |                    |
   |                    v
   |                 MySQL 8.0
   |
   +------> Roadmap Service (Java / Spring Boot :8080)
```

All containers communicate through the Docker bridge network:
`ivolve-network`.

## 3. Services

| Service | Technology | Internal Port | Host Port |
|---|---|---:|---:|
| frontend | Node.js / Express / EJS | 3000 | 3000 |
| auth-service | Python / Flask | 5000 | 5001 |
| roadmap-service | Java / Spring Boot | 8080 | 18081 |
| mysql | MySQL 8.0 | 3306 | Not published |

The frontend, Auth Service, and Roadmap Service are published on host ports 3000, 5001, and 18081 respectively. MySQL remains accessible only inside the Docker network. The alternate host ports avoid conflicts with existing host services on ports 5000, 8080, and 8081.

## 4. Persistence and Networking

- Docker network: `ivolve-network`
- Named volume: `mysql_data`
- MySQL data directory: `/var/lib/mysql`
- MySQL health check uses `mysqladmin ping`.
- Auth Service waits for MySQL to become healthy.

## 5. Environment Variables

The example variables are provided in `Docker/.env.example`.

For local use, create a separate environment file and provide
your own values. Do not commit `.env` files or real credentials.

The Compose configuration contains development fallback values.
They must not be used for production or cloud deployment.

## 6. Build and Run

From the repository root:

```bash
docker compose -f Docker/docker-compose.yml config
docker compose -f Docker/docker-compose.yml build
docker compose -f Docker/docker-compose.yml up -d
docker compose -f Docker/docker-compose.yml ps
```

Stop the services without deleting persistent data:

```bash
docker compose -f Docker/docker-compose.yml down
```

Do not use `down -v` when database data must be preserved.

## 7. Verification

The following checks were completed successfully on the local Ubuntu VM:

| Check | Result |
|---|---|
| Compose configuration validation | Passed |
| Frontend HTTP request | HTTP 200 |
| Auth health endpoint | HTTP 200 |
| Auth database connection | Connected |
| Roadmap API | HTTP 200 |
| MySQL health check | Healthy |
| All four containers | Running |

Test the frontend:

```bash
curl -i http://localhost:3000
```

Test backend connectivity from the frontend container:

```bash
docker exec ivolve-frontend node -e '
const axios = require("axios");

(async () => {
  for (const [name, url] of [
    ["AUTH", "http://auth-service:5000/health"],
    ["ROADMAP", "http://roadmap-service:8080/api/roadmap"]
  ]) {
    const response = await axios.get(url);
    console.log(name, response.status, response.data);
  }
})();
'
```

### Host Endpoint Verification

Run these checks from the repository host:

```bash
curl -i http://localhost:5001/health
curl -i http://localhost:18081/api/roadmap
curl -i http://localhost:3000
```

All three endpoints returned HTTP 200 during local verification.

## 8. MySQL Image Note

The initial `mysql:8.4` image had an empty
`/usr/local/bin/docker-entrypoint.sh`, causing an
`exec format error` during container startup.

The image was re-pulled and checked; the problem persisted.
The local database volume was confirmed empty before changing
the Compose image to `mysql:8.0`.

MySQL 8.0 then initialized successfully, passed its health check,
and the Auth Service confirmed its database connection.

## 9. Current Status

The local Docker Compose deployment is running and its
frontend-to-backend connectivity has been verified.

The next project phase is AWS infrastructure provisioning
using Terraform.
