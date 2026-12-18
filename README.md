# Linux Server Health Monitor

A lightweight Linux server monitoring and log management tool built with Bash scripting.

## Overview

Linux Server Health Monitor is a Bash-based system administration project designed to monitor essential Linux system resources, generate daily health reports, and automate log retention.

The project demonstrates practical Linux administration concepts through automation, resource monitoring, file management, error handling, and scheduled execution with Cron.

## Features

### 1. System Health Monitoring

The `system-health.sh` script monitors essential system resources:

- CPU usage
- RAM usage
- Disk usage
- System uptime
- Current user
- Running services
- Home directory size

### 2. Resource Thresholds

The monitoring script evaluates system resource usage and assigns health statuses.

| Resource | OK | CAREFUL | CRITICAL |
|---|---:|---:|---:|
| CPU | ≤ 40% | ≤ 80% | > 80% |
| RAM | ≤ 40% | ≤ 80% | > 80% |
| Disk | ≤ 30% | ≤ 80% | > 80% |

The overall system status reflects the most severe detected condition.

### 3. Log Management

The `log-cleanup.sh` script provides automated log maintenance.

- Daily log generation
- Automatic cleanup of `.log` files older than 10 days
- Successful deletion counter
- Failed deletion counter
- Error logging
- Exit status reporting

### 4. Automation with Cron

Both scripts can run automatically through Cron.

| Schedule | Task |
|---|---|
| Every day at 00:00 | System health monitoring |
| Every day at 00:10 | Log cleanup |

### 5. Error Handling

The scripts use Bash exit codes to report execution results.

| Exit Code | Meaning |
|---|---|
| 0 | Successful execution |
| 1 | Operation failed or deletion errors occurred |
| 2 | Critical system health status (system monitoring script) |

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

Runtime files such as counters, dates, and generated logs are created locally and excluded from Git tracking.

## Requirements

- Linux operating system
- Bash
- Cron
- Standard Linux utilities:
  - `top`
  - `free`
  - `df`
  - `awk`
  - `find`
  - `date`

## Installation

Clone the repository:

```bash
git clone https://github.com/isikgoktepe0/linux-server-health-monitor.git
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

Alternatively, run scripts using Bash:

```bash
bash scripts/system-health.sh
bash scripts/log-cleanup.sh
```

## Cron Configuration

Open the user's crontab:

```bash
crontab -e
```

Add the following entries, replacing `/path/to/linux-server-health-monitor` with the actual project directory:

```cron
0 0 * * * /bin/bash /path/to/linux-server-health-monitor/scripts/system-health.sh
10 0 * * * /bin/bash /path/to/linux-server-health-monitor/scripts/log-cleanup.sh
```

Verify scheduled tasks:

```bash
crontab -l
```

## Concepts Demonstrated

This project provides hands-on experience with:

- Linux system administration
- Bash scripting and automation
- Process execution and exit codes
- File and directory permissions
- Log management and retention
- Cron job scheduling
- Error handling
- Linux resource monitoring
- Git and GitHub version control

## Project Goals

The project was developed as part of a practical Linux System Administration and DevOps learning journey.

The main goal is to build practical automation tools while developing an understanding of Linux system behaviour and administration workflows.

## Future Improvements

- Email notifications for critical system conditions
- Configurable monitoring thresholds
- Improved log rotation and retention policies
- Network connectivity monitoring
- Historical resource usage analysis
- Monitoring dashboard integration

## License

This project is licensed under the MIT License.
