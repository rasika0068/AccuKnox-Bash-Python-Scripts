# AccuKnox Bash Scripts – DevOps Trainee Assessment

## Project Overview

This repository contains two Bash automation scripts developed as part of the AccuKnox DevOps Trainee Practical Assessment.

The scripts automate basic Linux system monitoring and application health checking.

## Project Objectives

### 1. System Health Monitoring Script

**File:** `scripts/system_health_monitor.sh`

Features:
- Monitors CPU utilization.
- Monitors memory utilization.
- Checks disk usage.
- Counts running processes.
- Generates alerts when CPU, memory, or disk usage exceeds configured thresholds.
- Stores monitoring reports in a log file.

Default alert thresholds:
- CPU: 80%
- Memory: 80%
- Disk: 80%

**Execution:**

```bash
chmod +x scripts/system_health_monitor.sh
./scripts/system_health_monitor.sh
```

**View monitoring logs:**

```bash
cat logs/system_health.log
```

### 2. Application Health Checker

**File:** `scripts/application_health_checker.sh`

Features:
- Accepts an application URL as an argument.
- Checks application availability using HTTP requests.
- Identifies successful HTTP responses (200–399) as UP.
- Identifies unsuccessful responses or connection failures as DOWN.
- Records health-check results in a log file.

**Execution:**

```bash
chmod +x scripts/application_health_checker.sh
./scripts/application_health_checker.sh http://localhost:4499
```

You can also provide another URL:

```bash
./scripts/application_health_checker.sh https://example.com
```

**View application health logs:**

```bash
cat logs/application_health.log
```

## Technologies Used

- Bash Shell Scripting
- Linux / Ubuntu
- curl
- Linux system commands (`free`, `df`, `ps`)
- Kubernetes (used to test the Wisecow application health endpoint)
- Git and GitHub

## Prerequisites

- Linux or Ubuntu environment
- Bash
- curl
- Standard Linux utilities: `free`, `df`, `ps`
- Kubernetes and kubectl only if testing against the Wisecow Kubernetes application

## Repository Structure

```text
AccuKnox-Bash-Python-Scripts/
├── scripts/
│   ├── system_health_monitor.sh
│   └── application_health_checker.sh
├── logs/
│   ├── system_health.log
│   └── application_health.log
└── README.md
```

Log files are generated automatically when the scripts are executed.

## Testing and Results

### System Health Monitoring

Successfully tested CPU, memory, disk usage, and running process monitoring. The script generated a timestamped report and saved it to the log file.

### Application Health Checker

Tested using the Wisecow application deployed on Kubernetes.

| Test Case | HTTP Status | Result |
|---|---:|---|
| Wisecow application available | 200 | UP |
| Unavailable local port | 000 | DOWN |

Both test cases produced the expected results.

## Author

Rasika Vasule

GitHub: https://github.com/rasika0068
