#!/bin/bash

# Author: Naru Koshin
# https://github.com/narukoshin
# Descr: Utility for creating and activating a Python virtual environment.
#
# Automation is the way i go - because im just lazy and want to go slep faster..

set -e

# checking if python is installed
if ! command -v python > /dev/null 2>&1 && ! command -v python3 > /dev/null 2>&1; then
    echo "Error: Python is installed or not in PATH."
    exit 1
fi

# checking if pip is installed
if ! command -v pip > /dev/null 2>&1 && ! command -v pip3 > /dev/null 2>&1; then
    echo "Error: pip is not installed or not in PATH."
    exit 1
fi

WORKDIR=$(pwd)
REQUIREMENTS_FILE="requirements.txt"

possible_dirs=(".venv" "venv" ".venv-linux" "venv-linux")

# Check for existing virtual environment directories and activate the first one found.
for dir in "${possible_dirs[@]}"; do
    if [ -d "$WORKDIR/$dir" ]; then
        echo "Activating virtual environment in $WORKDIR/$dir"
        source "$WORKDIR/$dir/bin/activate"
        exit 0
    fi
done

# If no virtual environment is found, create one in current directory.
echo "No virtual environment found. Creating one in $WORKDIR/.venv"
python3 -m venv "$WORKDIR/.venv"
source "$WORKDIR/.venv/bin/activate"

# Install dependencies.
if [ -f "$WORKDIR/$REQUIREMENTS_FILE" ]; then
    echo "Installing dependencies from $WORKDIR/$REQUIREMENTS_FILE"
    pip install -r "$WORKDIR/$REQUIREMENTS_FILE"
else
    echo "No requirements.txt found in $WORKDIR. Skipping dependency installation."
fi