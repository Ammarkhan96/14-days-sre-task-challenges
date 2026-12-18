
# Day 07 - Blackbox & Synthetic Monitoring

## Overview

This project implements synthetic monitoring using Prometheus
Blackbox Exporter and Grafana.

It checks whether an application is accessible through HTTP
and TCP probes and monitors response time.

## Architecture

Demo Application -> Blackbox Exporter -> Prometheus -> Grafana

## Tools

- Docker and Docker Compose
- Python
- Prometheus
- Blackbox Exporter
- Grafana

## Monitoring Checks

- HTTP endpoint availability
- TCP connectivity
- Probe success and failure
- Application response time

## Alert Rules

| Alert | Condition |
|---|---|
| WebsiteDown | HTTP probe fails |
| HighResponseTime | Response time above 2 seconds |
| TCPServiceDown | TCP probe fails |

## Start Project

```bash
docker compose config
docker compose up -d
docker compose ps
