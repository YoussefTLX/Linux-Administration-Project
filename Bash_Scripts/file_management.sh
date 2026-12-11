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

create_sample_files() {
    echo "Creating sample files..."

    if [ -f "$WORKSPACE/Documents/sample.txt" ]; then
        echo "sample.txt already exists."
    else
        echo "This is a sample document." > "$WORKSPACE/Documents/sample.txt"
        echo "sample.txt created."
    fi

    if [ -f "$WORKSPACE/Documents/notes.txt" ]; then
        echo "notes.txt already exists."
    else
        echo "These are project notes." > "$WORKSPACE/Documents/notes.txt"
        echo "notes.txt created."
    fi

    if [ -f "$WORKSPACE/Reports/report.txt" ]; then
        echo "report.txt already exists."
    else
        echo "This is a sample report." > "$WORKSPACE/Reports/report.txt"
        echo "report.txt created."
    fi
}

copy_file() {
    echo
    echo "4. Copying a file..."

    SOURCE="$WORKSPACE/Documents/sample.txt"
    DESTINATION="$WORKSPACE/Backups/sample_copy.txt"

    if [ -f "$SOURCE" ]; then
        if [ -e "$DESTINATION" ]; then
            echo "Copy destination already exists. Skipping."
        else
            cp "$SOURCE" "$DESTINATION"
            echo "File copied successfully."
        fi
    else
        echo "Error: Source file does not exist."
    fi
}


move_file() {
    echo
    echo "5. Moving a file..."

    SOURCE="$WORKSPACE/Documents/notes.txt"
    DESTINATION="$WORKSPACE/Reports/notes_moved.txt"

    if [ -f "$SOURCE" ]; then
        if [ -e "$DESTINATION" ]; then
            echo "Move destination already exists. Skipping."
        else
            mv "$SOURCE" "$DESTINATION"
            echo "File moved successfully."
        fi
    elif [ -f "$DESTINATION" ]; then
        echo "File has already been moved."
    else
        echo "Error: Source file does not exist."
    fi
}

rename_file() {
    echo
    echo "6. Renaming a file..."

    SOURCE="$WORKSPACE/Backups/sample_copy.txt"
    DESTINATION="$WORKSPACE/Backups/sample_renamed.txt"

    if [ -f "$SOURCE" ]; then
        if [ -e "$DESTINATION" ]; then
            echo "Rename destination already exists. Skipping."
        else
            mv "$SOURCE" "$DESTINATION"
            echo "File renamed successfully."
        fi
    elif [ -f "$DESTINATION" ]; then
        echo "File has already been renamed."
    else
        echo "Error: File to rename does not exist."
    fi
}

show_paths() {
    echo
    echo "7. Demonstrating file paths..."

    RELATIVE_PATH="$WORKSPACE/Documents/sample.txt"

    if [ -f "$RELATIVE_PATH" ]; then
        ABSOLUTE_PATH="$(realpath "$RELATIVE_PATH")"

        echo "Relative path: $RELATIVE_PATH"
        echo "Absolute path: $ABSOLUTE_PATH"
    else
        echo "Error: Sample file does not exist."
    fi
}

delete_test_file() {
    echo
    echo "8. Deleting a designated test file..."

    TEST_FILE="$WORKSPACE/Backups/delete_me.txt"

    if [ ! -f "$TEST_FILE" ]; then
        echo "This is a temporary test file." > "$TEST_FILE"
        echo "Test file created."
    fi

    if [ -f "$TEST_FILE" ]; then
        rm -- "$TEST_FILE"
        echo "Designated test file deleted."
    else
        echo "Error: Test file could not be created."
    fi
}

show_structure() {
    echo
    echo "9. Final directory structure..."
    find "$WORKSPACE" -maxdepth 3 -print | sort
}
main() {
    echo "================================"
    echo " FILE MANAGEMENT MODULE"
    echo "================================"

    create_workspace
    create_directories
    create_sample_files
    copy_file
    move_file
    rename_file
    show_paths
    delete_test_file
    show_structure

}

main
