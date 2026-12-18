
#!/bin/bash

# Take log file path as command-line argument
logfile="${1:-}"

# Check whether file path is provided
if [[ -z "$logfile" ]]; then
    echo "Error: Log file path required" >&2
    exit 1
fi

# Check whether log file exists
if [[ ! -f "$logfile" ]]; then
    echo "Error: File not found" >&2
    exit 1
fi

# Check whether file is readable
if [[ ! -r "$logfile" ]]; then
    echo "Error: Permission denied" >&2
    exit 1
fi

# Count failed login attempts
failed=$(grep -ciE 'failed password|authentication failure|login failed' "$logfile")

echo "Total failed login attempts: $failed"

echo
echo "Top 5 most common IP addresses:"

# Extract IP addresses, count occurrences, and display top 5
grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' "$logfile" |
    sort |
    uniq -c |
    sort -rn |
    head -5

