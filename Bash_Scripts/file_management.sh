#!/bin/bash

# ==========================================
# Linux Administration Project
# Module: File and Directory Management
# ID: LA-01
# ==========================================

WORKSPACE="FileManagement_Workspace"

create_workspace() {
    echo "Creating workspace..."

    if [ -d "$WORKSPACE" ]; then
        echo "Workspace already exists."
    else
        mkdir "$WORKSPACE"
        echo "Workspace created successfully."
    fi
}

create_directories() {
    echo "Creating directories..."

    mkdir -p "$WORKSPACE/Documents"
    mkdir -p "$WORKSPACE/Reports"
    mkdir -p "$WORKSPACE/Backups"

    echo "Directories created successfully."
}

main() {
    echo "================================"
    echo " FILE MANAGEMENT MODULE"
    echo "================================"

    create_workspace
    create_directories
}

main
