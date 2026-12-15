# Day 04 - Prometheus Alertmanager & Incident Response

## Project Overview

This project implements a local SRE alerting system using Prometheus,
Alertmanager, Node Exporter, Grafana and a Python webhook receiver.

## Architecture

Linux Host -> Node Exporter -> Prometheus -> Alertmanager -> Python Webhook Receiver

Grafana is used for system monitoring and visualization.

## Tools

- Docker
- Docker Compose
- Prometheus
- Alertmanager
- Node Exporter
- Grafana
- Python

## Alerts

| Alert | Condition | Severity |
|---|---|---|
| InstanceDown | Node Exporter is unreachable | Critical |
| HighCPUUsage | CPU usage above 80% | Warning |
| HighMemoryUsage | Memory usage above 85% | Warning |
| DiskSpaceLow | Root disk usage above 85% | Critical |

## Start the project

```bash
docker compose config
docker compose up -d
docker compose ps
