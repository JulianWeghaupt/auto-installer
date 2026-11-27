#!/bin/bash

check_binary() {
    if which "$1" > /dev/null 2>&1; then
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

HAS_PACMAN=$(check_binary pacman)
HAS_FLATPAK=$(check_binary flatpak)

print_found_binaries "$HAS_PACMAN" pacman
print_found_binaries "$HAS_FLATPAK" flatpak
