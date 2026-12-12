
#!/bin/bash

show_menu() {
    echo
    echo "================================"
    echo "       PROGRAM LAUNCHER"
    echo "================================"
    echo "1. Python"
    echo "2. C"
    echo "3. C++"
    echo "4. Java"
    echo "5. Bash"
    echo "6. Exit"
    echo "================================"
}

run_python() {
    echo
    echo "Running Python..."
    python3 Programs/Python/main.py
}

run_c() {
    echo
    echo "Compiling C..."
    mkdir -p build/c

    if gcc Programs/C/main.c -o build/c/main; then
        echo "Running C..."
        ./build/c/main
    else
        echo "C compilation failed."
    fi
}

run_cpp() {
    echo
    echo "Compiling C++..."
    mkdir -p build/cpp

    if g++ Programs/Cpp/main.cpp -o build/cpp/main; then
        echo "Running C++..."
        ./build/cpp/main
    else
        echo "C++ compilation failed."
    fi
}

run_java() {
    echo
    echo "Compiling Java..."
    mkdir -p build/java

    if javac -d build/java Programs/Java/Main.java; then
        echo "Running Java..."
        java -cp build/java Main
    else
        echo "Java compilation failed."
    fi
}

run_bash() {
    echo
    echo "Running Bash..."
    bash Programs/Bash/script.sh
}

main() {
    while true; do
        show_menu

        read -r -p "Choose a program (1-6): " choice

        case "$choice" in
            1) run_python ;;
            2) run_c ;;
            3) run_cpp ;;
            4) run_java ;;
            5) run_bash ;;
            6)
                echo "Exiting Program Launcher."
                break
                ;;
            *)
                echo "Invalid choice. Please choose 1-6."
                ;;
        esac
    done
}

main
