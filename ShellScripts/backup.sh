#!/usr/bin/env bash
# ==============================================================================
# Script Name : backup.sh
# Description : Creates a timestamped backup of a given source directory
# Author      : Aditya Chauhan (Roll No: 2601060109)
# Course      : BCA Semester 1 (2026-2027) - K.R. Mangalam University
# Usage       : ./backup.sh <source_directory> [backup_root_directory]
# ==============================================================================

set -u

# Validate argument count
if [ "$#" -lt 1 ]; then
    echo "Error: No source directory provided." >&2
    echo "Usage: $0 <source_directory> [backup_destination_directory]" >&2
    exit 1
fi

SOURCE_DIR="$1"
BACKUP_ROOT="${2:-./backups}"

# Check that source directory exists and is a directory
if [ ! -e "$SOURCE_DIR" ]; then
    echo "Error: Source path '$SOURCE_DIR' does not exist." >&2
    exit 2
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source path '$SOURCE_DIR' is not a directory." >&2
    exit 3
fi

# Create backup root directory if it does not already exist
if [ ! -d "$BACKUP_ROOT" ]; then
    echo "Backup directory '$BACKUP_ROOT' not found. Creating it..."
    if ! mkdir -p "$BACKUP_ROOT"; then
        echo "Error: Failed to create backup directory '$BACKUP_ROOT'." >&2
        exit 4
    fi
fi

# Build timestamped backup name using source folder basename
BASENAME="$(basename "$(cd "$SOURCE_DIR" && pwd)")"
TIMESTAMP="$(date '+%Y%m%d_%H%M%S')"
BACKUP_TARGET="${BACKUP_ROOT%/}/${BASENAME}_backup_${TIMESTAMP}"

# Copy source directory recursively into the timestamped backup target
echo "Starting backup of '$SOURCE_DIR' -> '$BACKUP_TARGET'..."
if cp -r "$SOURCE_DIR" "$BACKUP_TARGET"; then
    echo "Success: Backup created at '$BACKUP_TARGET'."
    exit 0
else
    echo "Error: Backup failed while copying '$SOURCE_DIR'." >&2
    exit 5
fi
