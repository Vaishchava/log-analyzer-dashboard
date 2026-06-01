# Log Analyzer Dashboard

A Bash-based Log Intelligence Dashboard for Linux log analysis and monitoring.

## Features

* Severity count analysis
* INFO / WARNING / ERROR / CRITICAL parsing
* Top recurring errors detection
* Incident detection using thresholds
* Recent failure tracking
* HTML dashboard generation

## Tech Used

* Bash
* grep
* awk
* sort
* uniq
* tail
* HTML

## Project Structure

```text
log-analyzer-dashboard/
│── analyzer.sh
│── logs/
│── reports/
│── README.md
```

## Run Project

```bash
chmod +x analyzer.sh
./analyzer.sh
```

## Open Dashboard

```bash
explorer.exe reports/dashboard.html
```

