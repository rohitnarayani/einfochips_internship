
#!/bin/bash

dir="${1:-}"

# Check whether directory path is provided
if [[ -z "$dir" ]]; then
    echo "Error: Directory path required" >&2
    exit 1
fi

# Check whether directory exists
if [[ ! -d "$dir" ]]; then
    echo "Error: Directory not found" >&2
    exit 1
fi

shopt -s nullglob

# Process files in the given directory
for file in "$dir"/*
do
    # Ignore directories and other non-regular files
    [[ -f "$file" ]] || continue

    filename="${file##*/}"

    # Ignore files without extensions
    [[ "$filename" == *.* ]] || continue

    # Ignore hidden files without extensions, such as .bashrc
    if [[ "$filename" == .* && "${filename#.}" != *.* ]]; then
        continue
    fi

    # Extract file extension
    extension="${filename##*.}"

    # Ignore files ending with a dot
    [[ -n "$extension" ]] || continue

    # Create extension folder
    mkdir -p -- "$dir/$extension"

    # Move file into its extension folder
    if mv -- "$file" "$dir/$extension/"; then
        echo "Moved $filename to $extension/"
    else
        echo "Error: Could not move $filename" >&2
    fi
done

echo "File organization completed!"


