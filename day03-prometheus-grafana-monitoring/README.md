
# Day 03 - Prometheus & Grafana Monitoring

## Objective
Build a Linux server monitoring system using
Prometheus, Node Exporter and Grafana.

## Architecture
Linux Server → Node Exporter → Prometheus → Grafana

## Tools Used
- Docker
- Docker Compose
- Prometheus
- Node Exporter
- Grafana
- PromQL

## Monitored Metrics
- CPU utilization
- Memory utilization
- Disk utilization
- Server uptime
- Network metrics
- Monitoring target availability

## Project Structure

```text
day03-prometheus-grafana-monitoring/
├── docker-compose.yml
├── prometheus/
│   └── prometheus.yml
├── grafana/
│   └── provisioning/
│       └── datasources/
│           └── datasource.yml
└── README.md
```

## Deployment

```bash
docker compose config
docker compose up -d
docker compose ps
```

## Access Services

- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000
- Node Exporter: http://localhost:9100/metrics

## Dashboard
Imported Node Exporter Full dashboard (ID: 1860).

## Failure Testing
Stopped Node Exporter and verified that
Prometheus detected the DOWN target.

Restarted Node Exporter and verified recovery.

## What I Learned
- Prometheus architecture
- Metrics collection
- Node Exporter configuration
- Grafana dashboards
- PromQL queries
- Docker Compose
- Monitoring failure detection
- Basic observability

## Challenge
14 Days of SRE Challenges - Day 03

