
#!/bin/bash

# Generate report filename using today's date
today=$(date +%Y-%m-%d)
report="report_${today}.txt"

# Check current directory permissions
if [[ ! -w . || ! -x . ]]; then
    echo "Error: Permission denied" >&2
    exit 1
fi

# Check whether report file can be created
if ! touch "$report" 2>/dev/null; then
    echo "Error: Permission denied" >&2
    exit 1
fi

# Generate system health report
if {
    echo "======================================"
    echo "       SYSTEM HEALTH REPORT"
    echo "======================================"
    echo "Date: $(date)"
    echo

    echo "CPU Usage:"
    top -bn1 | grep "Cpu(s)"
    echo

    echo "Memory Usage:"
    free -h
    echo

    echo "Disk Usage:"
    df -h
    echo

    echo "System Uptime:"
    uptime -p

    echo
    echo "======================================"

} >> "$report" 2>/dev/null; then
    echo "System health report saved in $report"
else
    echo "Error: Unable to write report" >&2
    exit 1
fi

