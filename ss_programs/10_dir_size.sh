
#!/bin/bash

dir="${1:-}"

# Check whether directory path is provided
if [[ -z "$dir" ]]; then
    echo "Error: Directory path required" >&2
    exit 1
fi

# Check whether directory exists
if [[ ! -d "$dir" ]]; then
    echo "Error: Directory does not exist" >&2
    exit 1
fi

# Check directory permissions
if [[ ! -r "$dir" || ! -x "$dir" ]]; then
    echo "Error: Permission denied" >&2
    exit 1
fi

# Calculate total directory size
size=$(du -sh -- "$dir" 2>/dev/null)
status=$?

# Check whether du completed successfully
if [[ $status -ne 0 ]]; then
    echo "Error: Permission denied or unable to access some files" >&2
    exit 1
fi

# Display total size
echo "Total size: ${size%%$'\t'*}"

