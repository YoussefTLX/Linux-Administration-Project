
#!/bin/bash

# ==========================================
# Linux Administration Project
# Module: Permissions and Users
# ID: LA-03
# ==========================================

WORKSPACE="Permissions_Workspace"
TEST_FILE="$WORKSPACE/sample.txt"

create_workspace() {
    echo "Creating permissions workspace..."

    mkdir -p "$WORKSPACE"

    if [ ! -f "$TEST_FILE" ]; then
        echo "This is a permissions test file." > "$TEST_FILE"
    fi

    echo "Workspace is ready."
}

show_permissions() {
    echo
    echo "Current file permissions:"
    ls -l "$TEST_FILE"
}

modify_permissions() {
    echo
    echo "Changing file permissions..."

    chmod 640 "$TEST_FILE"

    echo "Permissions changed to 640."
    ls -l "$TEST_FILE"
}

explain_permissions() {
    echo
    echo "================================"
    echo " PERMISSION EXPLANATION"
    echo "================================"

    echo "Owner:  Read and Write"
    echo "Group:  Read only"
    echo "Others: No permissions"

    echo
    echo "Permission values:"
    echo "Read    = 4"
    echo "Write   = 2"
    echo "Execute = 1"

    echo
    echo "Example: chmod 640"
    echo "Owner = 6 (4 + 2)"
    echo "Group = 4"
    echo "Others = 0"
}

show_user_info() {
    echo
    echo "================================"
    echo " USER AND GROUP INFORMATION"
    echo "================================"

    echo "Current username:"
    whoami

    echo
    echo "User ID and group IDs:"
    id

    echo
    echo "Current groups:"
    groups
}

admin_commands() {
    echo
    echo "================================"
    echo " SAFE ADMINISTRATIVE COMMANDS"
    echo "================================"

    echo "Checking sudo availability..."

    if command -v sudo ; then
        echo "sudo is installed."
        echo "Current user's administrative privileges:"
        sudo -l
    else
        echo "sudo is not installed."
    fi

    echo
    echo "No administrative changes will be made."
}

main() {
    echo "================================"
    echo " PERMISSIONS AND USERS - LA-03"
    echo "================================"

    create_workspace
    show_permissions
    modify_permissions
    explain_permissions
    show_user_info
    admin_commands

    
    
}

main
