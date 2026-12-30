
# Day 12 - Automated Linux Backup & Recovery

## Project Overview

A Bash-based backup automation project that creates compressed
backups, verifies integrity using SHA256 and tests data recovery.

## Tools
- Ubuntu Linux
- Bash
- tar
- gzip
- SHA256

## Features
- Automated file backup
- Compressed archive creation
- SHA256 integrity verification
- Backup retention (latest 5 backups)
- Backup logging
- Data restoration testing

## Run Backup

```bash
chmod +x scripts/backup.sh
./scripts/backup.sh
