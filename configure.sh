#!/bin/bash

set -e

BACKUP_DIR="./backup"
SOURCE="./configs/resolv.conf"
TARGET="/etc/resolv.conf"

# Check root privileges
if [[ $EUID -ne 0 ]]; then
    echo "Please run this script with sudo."
    exit 1
fi

# Check source file
if [[ ! -f "$SOURCE" ]]; then
    echo "Error: Source file $SOURCE does not exist."
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Backup current resolv.conf
cp -L "$TARGET" "$BACKUP_DIR/resolv.conf"

echo "Backup saved to $BACKUP_DIR/resolv.conf"

# Copy new configuration
cp "$SOURCE" "$TARGET"

echo "Successfully updated $TARGET"

