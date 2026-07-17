# Automated System Backup Pipeline

## Overview
This project is an automated system backup solution designed to compress and archive specific directories safely. It integrates Python for the core archiving logic and Bash scripting for system-level resource checks, ensuring backups only occur when sufficient disk space is available.

## Technologies Used
* **Python 3:** For executing cross-platform file compression and timestamping.
* **Bash / Shell Scripting:** For checking system metrics (disk usage) and conditional execution.
* **Linux Cron:** For automating the task to run on a daily schedule.
* **Git & GitHub:** For version control and source code management.

## Features
* **Pre-flight Checks:** The Bash script verifies that disk usage is below 90% before initiating the backup.
* **Automated Archiving:** Python generates a `.zip` file with a dynamic timestamp (`YYYYMMDD_HHMMSS`).
* **Error Handling & Logging:** All activities, whether successful or failed, are logged into a `backup.log` file for observability.

## How It Works
1. The Linux `cron` daemon triggers the `run_backup.sh` script daily.
2. The Bash script checks the root (`/`) directory space.
3. If space is adequate, it calls `backup.py`.
4. Python compresses the `./my_data` directory and saves it to `./backup_folder`.
5. The results are appended to `backup.log`.

## Setup and Usage
1. Clone the repository to your local machine.
2. Make the bash script executable:
   `chmod +x run_backup.sh`
3. Run the script manually to test:
   `./run_backup.sh`
4. Check the `backup.log` file to verify the status.
