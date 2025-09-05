# filepath: log.sh
#!/bin/bash

target_file="$HOME/$USER-log"
log_message="$1"

# Check if both arguments are provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <log_message>" >&2
    exit 1
fi

# Check if target file directory exists, create if it doesn't
target_dir=$(dirname "$target_file")
if [ ! -d "$target_dir" ]; then
    mkdir -p "$target_dir"
fi

# Get current date and time in the required format [YYYY/MM/DD HH:MM]
timestamp=$(date '+%Y/%m/%d %H:%M')

# Append the formatted log entry to the target file (creates file if doesn't exist)
echo "[$timestamp]: $log_message" >> "$target_file"

echo "Log entry added to $target_file"
