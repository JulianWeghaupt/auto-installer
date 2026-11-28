#!/bin/bash

check_path() {
    if [ -f "$1" ]; then
        echo true
    else
        echo false
    fi
}

sanitize_packages() {
    local -A seen_packages=()
    local unique_packages=()

    for package in "${requested_packages[@]}"; do
        if [[ -z "${seen_packages[$package]}" ]]; then
            unique_packages+=("$package")
            seen_packages["$package"]=1
        fi
    done

    requested_packages=("${unique_packages[@]}")
}

print_found_binaries() {
    if [ "$1" = true ]; then
        echo "binary for $2 found"
    else
        echo "no binary for $2 found"
    fi
}
