># Linux Server Health Monitor

A Bash-based Linux system monitoring and log management tool.

## Overview

Linux Server Health Monitor is a lightweight automation project developed to monitor basic system resources, generate daily health reports, and automatically clean up old log files.

The project uses Bash scripting and Cron to automate recurring system administration tasks.

## Features

### System Health Monitoring
- CPU usage monitoring
- RAM usage monitoring
- Disk usage monitoring
- System uptime information
- Current user information
- Running services information
- Daily health reports
- Overall system status: OK, CAREFUL, or CRITICAL

### Log Management
- Daily log file generation
- Automatic cleanup of logs older than 10 days
- Deleted and failed file counters
- Error handling
- Exit status reporting

### Automation
- Daily execution using Cron
- Separate monitoring and cleanup scripts

## Project Structure

```text
linux-server-health-monitor/
├── scripts/
│   ├── system-health.sh
│   └── log-cleanup.sh
├── logs/
│   └── .gitkeep
├── reports/
│   └── .gitkeep
├── .gitignore
└── README.md
```

Runtime files such as counters and generated logs are created locally and excluded from Git.

## Requirements

- Linux operating system
- Bash
- Cron
- Standard Linux utilities

## Installation

Clone the repository:

```bash
git clone YOUR_REPOSITORY_URL
cd linux-server-health-monitor
```

Make scripts executable:

```bash
chmod +x scripts/*.sh
```

## Usage

Run system health monitoring:

```bash
./scripts/system-health.sh
```

Run log cleanup:

```bash
./scripts/log-cleanup.sh
```

## Cron Configuration

To schedule daily execution, edit your crontab:

```bash
crontab -e
```

Add:

```cron
0 0 * * * /bin/bash /path/to/linux-server-health-monitor/scripts/system-health.sh
10 0 * * * /bin/bash /path/to/linux-server-health-monitor/scripts/log-cleanup.sh
```

## Learning Objectives

This project demonstrates practical Linux system administration concepts:

- Bash scripting
- Process execution and exit codes
- File and directory permissions
- Log management
- Cron scheduling
- Error handling
- Linux system monitoring

## Status

Project developed as part of a hands-on Linux System Administration and DevOps learning journey.

