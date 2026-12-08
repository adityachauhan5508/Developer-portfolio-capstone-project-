#!/usr/bin/env bash
# ==============================================================================
# Script Name : sysinfo.sh
# Description : Displays system, user, OS, kernel, disk, memory, and session info
# Author      : Aditya Chauhan (Roll No: 2601060109)
# Course      : BCA Semester 1 (2026-2027) - K.R. Mangalam University
# ==============================================================================

set -u

# Gather system metadata safely
CURRENT_USER="$(whoami)"
HOST_NAME="$(hostname)"
OS_NAME="$(awk -F= '/^PRETTY_NAME=/ {gsub(/"/, "", $2); print $2}' /etc/os-release 2>/dev/null || uname -o)"
KERNEL_INFO="$(uname -srm)"
CURRENT_DATE="$(date '+%Y-%m-%d %H:%M:%S %Z')"
WORK_DIR="$(pwd)"

# Logged-in users (fallback to current user if `who` returns empty in minimal WSL sessions)
LOGGED_IN="$(who 2>/dev/null)"
if [ -z "$LOGGED_IN" ]; then
    LOGGED_IN="$CURRENT_USER (active shell session; no utmp entries in minimal WSL)"
fi

echo "============================================================"
echo "          SYSTEM INFORMATION REPORT - ADITYA CHAUHAN        "
echo "============================================================"
echo "Current Username    : $CURRENT_USER"
echo "Hostname            : $HOST_NAME"
echo "Operating System    : $OS_NAME"
echo "Kernel Information  : $KERNEL_INFO"
echo "Current Date & Time : $CURRENT_DATE"
echo "Working Directory   : $WORK_DIR"
echo "------------------------------------------------------------"
echo "Logged-in User(s):"
echo "$LOGGED_IN"
echo "------------------------------------------------------------"
echo "Memory Usage (free -h):"
free -h
echo "------------------------------------------------------------"
echo "Disk Usage (df -h /):"
df -h /
echo "============================================================"
echo "System information report completed successfully."
