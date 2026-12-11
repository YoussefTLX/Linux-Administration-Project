
#!/bin/bash

# ==========================================
# Linux Administration Project
# Module: Searching and Text Processing
# ID: LA-02
# ==========================================

WORKSPACE="TextProcessing_Workspace"
REPORT="$WORKSPACE/search_report.txt"

create_workspace() {
    echo "Creating workspace..."

    mkdir -p "$WORKSPACE/Logs"
    mkdir -p "$WORKSPACE/Data"

    echo "Workspace is ready."
}

create_sample_files() {
    echo "Creating sample files..."

    cat > "$WORKSPACE/Logs/system.log" <<EOF
INFO: System started
ERROR: Disk space is low
INFO: User logged in
WARNING: Memory usage is high
ERROR: Backup failed
INFO: System check completed
EOF

    cat > "$WORKSPACE/Logs/application.log" <<EOF
INFO: Application started
ERROR: Database connection failed
INFO: New session created
WARNING: Slow response detected
ERROR: Invalid user input
INFO: Application closed
EOF

    cat > "$WORKSPACE/Data/users.txt" <<EOF
Ahmed
Mohamed
Ali
Ahmed
Sara
Mohamed
Omar
EOF

    cat > "$WORKSPACE/Data/events.txt" <<EOF
Login
Logout
Login
Login
Download
Logout
Upload
EOF

    echo "Sample files created."
}

search_files() {
    echo
    echo "Searching for log files..."

    find "$WORKSPACE" -type f -name "*.log"
}

search_errors() {
    echo
    echo "Searching for ERROR messages..."

    grep -nHi "ERROR" "$WORKSPACE"/Logs/*.log
}

process_text() {
    echo
    echo "First 3 lines of system.log:"
    head -n 3 "$WORKSPACE/Logs/system.log"

    echo
    echo "Last 3 lines of system.log:"
    tail -n 3 "$WORKSPACE/Logs/system.log"

    echo
    echo "Users sorted alphabetically:"
    sort "$WORKSPACE/Data/users.txt"

    echo
    echo "Unique users:"
    sort "$WORKSPACE/Data/users.txt" | uniq

    echo
    echo "Event frequency:"
    sort "$WORKSPACE/Data/events.txt" | uniq -c
}

count_data() {
    echo
    echo "Counting matching files and lines..."

    matching_files=$(grep -il "ERROR" "$WORKSPACE"/Logs/*.log | wc -l)
    matching_lines=$(grep -ih "ERROR" "$WORKSPACE"/Logs/*.log | wc -l)

    echo "Files containing ERROR: $matching_files"
    echo "Lines containing ERROR: $matching_lines"

    echo
    echo "Statistics for users.txt:"
    wc "$WORKSPACE/Data/users.txt"
}

save_report() {
    echo "Generating report..."

    {
        echo "================================"
        echo " TEXT PROCESSING REPORT - LA-02"
        echo "================================"

        echo
        echo "Log files:"
        find "$WORKSPACE" -type f -name "*.log"

        echo
        echo "ERROR messages:"
        grep -nHi "ERROR" "$WORKSPACE"/Logs/*.log

        echo
        echo "First 3 lines of system.log:"
        head -n 3 "$WORKSPACE/Logs/system.log"

        echo
        echo "Last 3 lines of system.log:"
        tail -n 3 "$WORKSPACE/Logs/system.log"

        echo
        echo "Sorted users:"
        sort "$WORKSPACE/Data/users.txt"

        echo
        echo "Unique users:"
        sort "$WORKSPACE/Data/users.txt" | uniq

        echo
        echo "Event frequency:"
        sort "$WORKSPACE/Data/events.txt" | uniq -c

        echo
        echo "File statistics:"
        wc "$WORKSPACE/Data/users.txt"

        echo
        echo "Files containing ERROR:"
        grep -il "ERROR" "$WORKSPACE"/Logs/*.log | wc -l

        echo
        echo "Lines containing ERROR:"
        grep -ih "ERROR" "$WORKSPACE"/Logs/*.log | wc -l

    } > "$REPORT"

    echo "Report saved to: $REPORT"
}

main() {
    echo "================================"
    echo " TEXT PROCESSING MODULE - LA-02"
    echo "================================"

    create_workspace
    create_sample_files
    search_files
    search_errors
    process_text
    count_data
    save_report

    
}

main
