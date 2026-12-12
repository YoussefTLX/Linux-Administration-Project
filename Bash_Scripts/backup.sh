
#!/bin/bash

# ==========================================
# Linux Administration Project
# Module: Backup and Restore
# ID: LA-05
# ==========================================

WORKSPACE="Backup_Workspace"
SOURCE="$WORKSPACE/Source"
BACKUP="$WORKSPACE/Backups"
RESTORE="$WORKSPACE/Restored"

create_workspace() {
    echo "Creating backup workspace..."

    mkdir -p "$SOURCE"
    mkdir -p "$BACKUP"
    mkdir -p "$RESTORE"

    if [ ! -f "$SOURCE/sample.txt" ]; then
        echo "This is a sample file for backup testing." > "$SOURCE/sample.txt"
    fi

    if [ ! -f "$SOURCE/notes.txt" ]; then
        echo "These are important project notes." > "$SOURCE/notes.txt"
    fi

    echo "Workspace is ready."
}

create_backup() {
    echo
    echo "Creating backup..."

    if [ ! -d "$SOURCE" ] || [ -z "$(ls -A "$SOURCE")" ]; then
        echo "Error: Source directory is missing or empty."
        return 1
    fi

    TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
    BACKUP_FILE="$BACKUP/backup_$TIMESTAMP.tar.gz"

    if tar -czf "$BACKUP_FILE" -C "$WORKSPACE" Source; then
        echo "Backup created successfully."
        echo "Backup file: $BACKUP_FILE"
    else
        echo "Error: Backup creation failed."
        return 1
    fi
}

restore_file() {
    echo
    echo "Restoring sample.txt..."

    if [ ! -f "$SOURCE/sample.txt" ]; then
        echo "Error: Original sample.txt does not exist."
        return 1
    fi

    cp "$SOURCE/sample.txt" "$RESTORE/sample.txt"

    if [ $? -eq 0 ]; then
        echo "File restored successfully."
    else
        echo "Error: File restoration failed."
        return 1
    fi
}

show_backups() {
    echo
    echo "Available backups:"
    find "$BACKUP" -type f -name "*.tar.gz"
}

main() {
    echo "================================"
    echo " BACKUP AND RESTORE - LA-05"
    echo "================================"

    create_workspace
    create_backup
    restore_file
    show_backups

   
    
}

main
