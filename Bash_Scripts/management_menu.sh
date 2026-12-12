
#!/bin/bash

# ==========================================
# Linux Administration Project
# Module: Management Menu
# ID: LA-06
# ==========================================

show_menu() {
    echo
    echo "================================"
    echo " LINUX ADMINISTRATION MENU"
    echo "================================"
    echo "1. File Management"
    echo "2. Text Processing"
    echo "3. Permissions and Users"
    echo "4. System Information"
    echo "5. Backup and Restore"
    echo "6. Exit"
    echo "================================"
}

run_module() {
    SCRIPT_PATH="$1"

    if [ ! -f "$SCRIPT_PATH" ]; then
        echo "Error: Module script not found: $SCRIPT_PATH"
        return 1
    fi

    echo
    echo "Launching $SCRIPT_PATH..."
    bash "$SCRIPT_PATH"

    if [ $? -eq 0 ]; then
        echo
        echo "Module finished."
    else
        echo
        echo "Module execution failed."
    fi
}

main() {
    while true; do
        show_menu

        read -r -p "Enter your choice: " choice

        case "$choice" in
            1)
                run_module "Bash_Scripts/file_management.sh"
                ;;
            2)
                run_module "Bash_Scripts/text_processing.sh"
                ;;
            3)
                run_module "Bash_Scripts/permissions.sh"
                ;;
            4)
                run_module "Bash_Scripts/system_info.sh"
                ;;
            5)
                run_module "Bash_Scripts/backup.sh"
                ;;
            6)
                echo "Exiting Linux Administration Menu."
                break
                ;;
            *)
                echo "Invalid choice. Please enter a number from 1 to 6."
                ;;
        esac
    done
}

main 
