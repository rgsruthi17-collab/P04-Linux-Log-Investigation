#!/bin/bash

# P04 - Linux Log File Investigation

LOG_FILE="${1:-}"

if [[ -z "$LOG_FILE" ]]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

if [[ ! -f "$LOG_FILE" ]]; then
    echo "Error: Log file not found: $LOG_FILE"
    exit 1
fi

echo "=================================="
echo "     LINUX LOG INVESTIGATION"
echo "=================================="

echo
echo "1. ERROR MESSAGES"
grep -in "error" "$LOG_FILE" || echo "No errors found."

echo
echo "2. WARNING MESSAGES"
grep -in "warning" "$LOG_FILE" || echo "No warnings found."

echo
echo "3. REPEATED ERROR MESSAGES"
grep -i "error" "$LOG_FILE" |
sort |
uniq -c |
sort -nr

echo
echo "Investigation completed."

