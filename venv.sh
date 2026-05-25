#!/bin/bash

# Author: Naru Koshin
# https://github.com/narukoshin
# Descr: Utility for creating and activating a Python virtual environment.
#
# Automation is the way i go - because im just lazy and want to go slep faster..

set +e

venv() {
    # checking if python is installed
    if ! command -v python > /dev/null 2>&1 && ! command -v python3 > /dev/null 2>&1; then
        echo "Error: Python is installed or not in PATH."
        return 1
    fi

    # checking if pip is installed
    if ! command -v pip > /dev/null 2>&1 && ! command -v pip3 > /dev/null 2>&1; then
        echo "Error: pip is not installed or not in PATH."
        return 1
    fi

    WORKDIR=$(pwd)
    REQUIREMENTS_FILE="requirements.txt"

    possible_dirs=(".venv" "venv" ".venv-linux" "venv-linux")

    # Check for existing virtual environment directories and activate the first one found.
    for dir in "${possible_dirs[@]}"; do
        if [ -d "$WORKDIR/$dir" ]; then
            echo "Activating virtual environment in $WORKDIR/$dir"
            source "$WORKDIR/$dir/bin/activate" || echo "failed" && return 1
            return 0
        fi
    done

    # If no virtual environment is found, create one in current directory.
    echo "No virtual environment found. Creating one in $WORKDIR/.venv"
    python3 -m venv "$WORKDIR/.venv" || echo "venv creation failed"
    source "$WORKDIR/.venv/bin/activate" || echo "venv activating failed"

    # Install dependencies.
    if [ -f "$WORKDIR/$REQUIREMENTS_FILE" ]; then
        echo "Installing dependencies from $WORKDIR/$REQUIREMENTS_FILE"
        pip install -r "$WORKDIR/$REQUIREMENTS_FILE" || echo "requirement installation failed"
    else
        echo "No requirements.txt found in $WORKDIR. Skipping dependency installation."
    fi
    return 0
}
