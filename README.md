# Linux Administration & Programming Languages Project

**Linux Bash Automation, System Administration, Programming, and Git/GitHub**

## 1. Project Overview

This project demonstrates practical Linux system administration, Bash scripting, programming in multiple languages, and version control using Git and GitHub.

It combines automated Linux administration tasks with programming implementations in five languages: Python, C, C++, Java, and Bash.

The project was developed and tested in an Ubuntu environment.

## 2. Project Objectives

- Practice Linux command-line operations and system administration.
- Develop Bash scripts for automation and management tasks.
- Understand file permissions, users, and groups.
- Perform file searching, text processing, and backup operations.
- Implement basic programs using multiple programming languages.
- Learn Git version control and GitHub collaboration workflows.
- Practice branches, commits, pushes, pull requests, and merging.

## 3. Project Features

### A. Linux Administration and Bash Automation

The project includes six Bash scripts:

| Script | Description |
|---|---|
| `file_management.sh` | Creates and manages files and directories. |
| `text_processing.sh` | Searches, filters, sorts, and processes text. |
| `permissions.sh` | Demonstrates Linux permissions and user information. |
| `system_info.sh` | Collects and displays system information. |
| `backup.sh` | Performs backup and restore operations. |
| `management_menu.sh` | Provides a menu to access the administration modules. |

### B. Programming Languages

The project contains five programs that display a Hello World message and a simplified ASCII representation of the King Salman International University logo.

| Language | Source file | Execution |
|---|---|---|
| Python | `Programs/Python/main.py` | `python3 Programs/Python/main.py` |
| C | `Programs/C/main.c` | `gcc Programs/C/main.c -o main && ./main` |
| C++ | `Programs/Cpp/main.cpp` | `g++ Programs/Cpp/main.cpp -o main && ./main` |
| Java | `Programs/Java/Main.java` | `javac Programs/Java/Main.java && java -cp Programs/Java Main` |
| Bash | `Programs/Bash/script.sh` | `bash Programs/Bash/script.sh` |

### C. Program Launcher

The project also includes `run_programs.sh`, a menu-driven Bash script that allows users to select and execute any of the five programming language programs.

Run it using:

```bash
bash run_programs.sh
```

The launcher automatically compiles C, C++, and Java programs before executing them.

## 4. Project Directory Structure

```text
Linux-Administration-Project/
│
├── Bash_Scripts/
│   ├── backup.sh
│   ├── file_management.sh
│   ├── management_menu.sh
│   ├── permissions.sh
│   ├── system_info.sh
│   └── text_processing.sh
│
├── Programs/
│   ├── Bash/
│   │   └── script.sh
│   ├── C/
│   │   └── main.c
│   ├── Cpp/
│   │   └── main.cpp
│   ├── Java/
│   │   └── Main.java
│   └── Python/
│       └── main.py
│
├── Reports/
├── Screenshots/
├── run_programs.sh
├── .gitignore
└── README.md
```

## 5. Requirements and Installation

The following tools are required to run all project modules:

- Ubuntu Linux
- Bash
- Git
- Python 3
- GCC compiler
- G++ compiler
- Java JDK

Update the package list:

```bash
sudo apt update
```

Install the required tools:

```bash
sudo apt install git python3 gcc g++ openjdk-21-jdk
```

Verify the installations:

```bash
git --version
python3 --version
gcc --version
g++ --version
java -version
javac -version
```

## 6. How to Run the Project

Clone the repository:

```bash
git clone git@github.com:YoussefTLX/Linux-Administration-Project.git
```

Enter the project directory:

```bash
cd Linux-Administration-Project
```

### Run the Linux Administration Menu

```bash
bash Bash_Scripts/management_menu.sh
```

### Run the Programming Languages Menu

```bash
bash run_programs.sh
```

You can also execute each program individually using the commands in Section 3.

## 7. Git and GitHub Version Control

Git was used to manage the project's development and track changes.

The workflow included:

- Repository initialization and configuration.
- Staging and committing changes.
- Viewing commit history and differences.
- Connecting the local repository to GitHub.
- Secure authentication using SSH.
- Creating and managing feature branches.
- Pushing and pulling changes.
- Creating and merging Pull Requests.
- Keeping the main branch synchronized with GitHub.

Common Git commands used:

```bash
git status
git add .
git commit -m "Commit message"
git log --oneline
git diff
git push
git pull
git branch
git switch main
```

## 8. Project Repository

GitHub Repository:

https://github.com/YoussefTLX/Linux-Administration-Project

## 9. Project Deliverables

- Six Bash administration scripts.
- Five programming language implementations.
- Two menu-driven launcher scripts.
- Git and GitHub version control history.
- Project documentation and screenshots.
- Final project report.

## 10. Conclusion

This project provided practical experience with Linux system administration, Bash automation, programming fundamentals, and Git/GitHub version control.

It demonstrates the ability to organize a software project, implement command-line tools, work with multiple programming languages, and manage development through a structured version control workflow.
