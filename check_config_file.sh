#!/bin/bash

load_config() {
    local config_file="$1"
    local line_number=0
    local line

    if [ ! -f "$config_file" ]; then
        echo "Error: Invalid config file: $config_file"
        exit 1
    fi

    # Check if config file is empty or contains only whitespace
    if ! grep -q '[^[:space:]]' "$config_file"; then
        echo "Error: Config file is empty or contains only whitespace: $config_file"
        exit 1
    fi

    while IFS= read -r line || [ -n "$line" ]; do
        ((line_number++))

        # Check if line starts with whitespace
        if [[ "$line" =~ ^[[:space:]] ]]; then
            echo "Error: Leading whitespace in $config_file at line $line_number"
            exit 1
        fi

        # Check if line contains multiple parameters
        if [[ "$line" =~ [[:space:]] ]]; then
            echo "Error: Multiple parameters in $config_file at line $line_number"
            exit 1
        fi

        # Add valid line to requested_packages
        requested_packages+=("$line")

    done < "$config_file"
}

