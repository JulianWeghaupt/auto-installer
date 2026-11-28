#!/bin/bash

download_with_pacman() {
    local packages=("$@")
    command="pacman -S "${packages[@]}""

    echo $command
    if pacman -S "${packages[@]}"; then
        echo "Success: All requested packages were installed successfully."
    else
        local exit_code=$?
        echo "Error: pacman failed with exit code $exit_code."
    fi
}
