# Day 06 - SLI, SLO, SLA & Error Budget

## Project Overview
A practical SRE project that measures application availability and
response latency using Python, Prometheus and Grafana.

## Architecture
Python Flask App -> Prometheus -> SLI/SLO Rules -> Grafana

## Tools
- Python Flask
- Prometheus
- PromQL
- Grafana
- Docker Compose

## SLO Targets
- Availability: 99%
- P95 response latency: below 500ms
- Error budget: 1%

## Start
```bash
docker compose config
docker compose up -d --build
docker compose ps
