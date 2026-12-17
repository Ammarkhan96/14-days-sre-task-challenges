# Day 05 - Centralized Logging with Grafana Loki

## Project Overview

This project demonstrates centralized application log collection,
storage, and analysis using Grafana Alloy and Loki.

## Architecture

Application Log Files
        |
        v
Grafana Alloy
        |
        v
Grafana Loki
        |
        v
Grafana Explore

## Tools

- Docker
- Docker Compose
- Grafana Alloy
- Grafana Loki
- Grafana

## Services

| Service | URL |
|---|---|
| Grafana | http://localhost:3003 |
| Loki | http://localhost:3101 |
| Alloy UI | http://localhost:12346 |

## Start

docker compose config
docker compose up -d
docker compose ps

## Generate logs

chmod +x scripts/generate-logs.sh
./scripts/generate-logs.sh

## LogQL queries

All logs:

{job="demo-app"}

Errors:

{job="demo-app"} |= "ERROR"

Warnings:

{job="demo-app"} |= "WARNING"

Database errors:

{job="demo-app"} |= "Database connection failed"

Count errors over five minutes:

count_over_time({job="demo-app"} |= "ERROR" [5m])

## Useful troubleshooting commands

docker compose ps
docker compose logs alloy
docker compose logs loki
docker compose logs grafana

## Cleanup

docker compose down

To remove stored project data too:

docker compose down -v

## Learning Outcomes

- Understand centralized logging.
- Collect log files using Grafana Alloy.
- Store logs in Grafana Loki.
- Configure Loki datasource in Grafana.
- Search logs using LogQL.
- Investigate application errors.
Logs are collected, forwarded to Loki, and visualized through Grafana.
