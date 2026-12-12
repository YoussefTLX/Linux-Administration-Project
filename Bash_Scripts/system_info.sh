
#!/bin/bash

# ==========================================
# Linux Administration Project
# Module: System Information
# ID: LA-04
# ==========================================

WORKSPACE="SystemInfo_Workspace"
REPORT="$WORKSPACE/system_report.txt"

create_workspace() {
    echo "Creating system information workspace..."

    mkdir -p "$WORKSPACE"

    echo "Workspace is ready."
}

collect_system_info() {
    echo
    echo "================================"
    echo " SYSTEM INFORMATION"
    echo "================================"

    echo
    echo "Current username:"
    whoami

    echo
    echo "Current date:"
    date

    echo
    echo "Hostname:"
    hostname

    echo
    echo "Working directory:"
    pwd

    echo
    echo "Disk usage:"
    df -h

    echo
    echo "Memory usage:"
    free -h

    echo
    echo "Running processes:"
    ps aux
}

save_report() {
    echo
    echo "Generating system report..."

    {
        echo "================================"
        echo " SYSTEM INFORMATION REPORT - LA-04"
        echo "================================"

        echo
        echo "Current username:"
        whoami

        echo
        echo "Current date:"
        date

        echo
        echo "Hostname:"
        hostname

        echo
        echo "Working directory:"
        pwd

        echo
        echo "Disk usage:"
        df -h

        echo
        echo "Memory usage:"
        free -h

        echo
        echo "Running processes:"
        ps aux

    } > "$REPORT"

    echo "Report saved successfully: $REPORT"
}

main() {
    echo "================================"
    echo " SYSTEM INFORMATION - LA-04"
    echo "================================"

    create_workspace
    collect_system_info
    save_report

    
    
}

main
