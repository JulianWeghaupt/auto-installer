#!/bin/bash

check_binary() {
    if command -v "$1" > /dev/null 2>&1; then
        echo true
    else
        echo false
    fi
}

print_found_binaries() {
    if [ "$1" = true ]; then
        echo "binary for $2 found"
    else
        echo "no binary for $2 found"
    fi
}

show_help() {
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  -h    Show this help message"
    echo "  -f    Use given Config file"
}

unknown_flag() {
    echo "Error: Unknown option: $1"
    echo "Use -h for help."
    exit 1
}

# Parse arguments
while getopts ":hf" opt; do
    case "$opt" in
        h)
            show_help
            exit 0
	    ;;
        f)
	    echo "test"
	    ;;
        \?)
            unknown_flag "-$OPTARG"
	    exit 0
            
    esac
done

if [ $(check_binary pacman) = true ]; then
    echo "pacman found"
else
    echo "no pacman found"
fi
