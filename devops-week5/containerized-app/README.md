# Dockerized Multi-Service Application

A Python API and Redis application running through Docker Compose.

## Architecture

- Python API: port 8000 inside the container
- Redis: port 6379 inside the container
- Host API endpoint: http://localhost:8085
- Docker bridge network: week5-network
- Persistent volume: redis-data

## Start

docker compose up -d --build

## Verify

curl http://localhost:8085/health

## Logs

docker compose logs

## Stop

docker compose down
