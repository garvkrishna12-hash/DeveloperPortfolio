# Q2 — CO2: Bash Automation Scripts

This directory contains shell scripts designed to automate routine system monitoring and file backup tasks.

## Scripts Included

| Script Name | Purpose | Key Commands Used |
| :--- | :--- | :--- |
| **`system_health.sh`** | Generates a quick summary of system uptime, user details, and root disk space. | `date`, `whoami`, `uptime`, `df -h`, `awk` |
| **`backup_files.sh`** | Automatically creates a timestamped folder and backs up files from the `Linux/` directory. | `mkdir -p`, `cp -r`, `if [ -d ... ]`, `ls -lh` |

## How to Run
1. Grant execution permissions: `chmod +x system_health.sh backup_files.sh`
2. Run a script: `./system_health.sh`
