# Day 13 - Linux Disk Space Monitoring & Alerting

## Overview
A Bash-based SRE project that monitors Linux disk
usage and generates alerts when disk usage becomes high.

## Features
- Monitors mounted filesystem disk usage
- Warning threshold at 80%
- Critical threshold at 90%
- Generates disk monitoring reports
- Maintains monitoring logs
- Supports automatic execution through cron

## Tools
- Linux
- Bash Scripting
- df
- awk
- Cron

## Run

```bash
chmod +x scripts/disk-monitor.sh
./scripts/disk-monitor.sh
