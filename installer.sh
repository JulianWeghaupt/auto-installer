#!/bin/bash

source "$(dirname "$0")/check_config_file.sh"
source "$(dirname "$0")/helpers.sh"
source "$(dirname "$0")/use_pacman.sh"

requested_packages=()

check_binary() {
    if command -v "$1" > /dev/null 2>&1; then
        echo true
    else
        echo false
    fi
}

show_help() {
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  -h       Show this help message"
    echo "  -f PATH  Use given Config file"
}

unknown_flag() {
    echo "Error: Unknown option: $1"
    echo "Use -h for help."
    exit 1
}

# Handle execution without parameters
if [ $# -eq 0 ]; then
    echo "Error: No parameters provided."
    show_help
    exit 1
fi

# Parse arguments
while getopts ":hf:" opt; do
    case "$opt" in
        h)
            show_help
            exit 0
            ;;

        f)
            CONFIG_FILE="$OPTARG"
            load_config "$CONFIG_FILE"
            ;;

        \?)
            unknown_flag "-$OPTARG"
            ;;

        :)
            echo "Error: Option -$OPTARG requires an argument."
            exit 1
            ;;
    esac
done

sanitize_packages
download_with_pacman "${requested_packages[@]}"

