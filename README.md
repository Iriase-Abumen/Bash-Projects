# Bash Projects

## About This Project

This repository contains a collection of practical Bash scripting projects developed as part of my journey into Linux system administration and DevOps engineering.

Bash scripting is an important skill in DevOps because it allows engineers to automate repetitive tasks, manage system services, monitor server resources, and perform routine administrative operations directly from the command line.

The goal of this repository is to build practical experience with Bash by solving simple, real-world problems that Linux and DevOps engineers encounter in their daily work.

Each project focuses on a particular task and demonstrates how shell scripts can make system administration easier, faster, and more efficient.

## Project Objectives

- Understand the fundamentals of Bash scripting.
- Automate repetitive Linux administrative tasks.
- Work with files and directories using shell commands.
- Monitor basic server health and system resources.
- Check the status of important Linux services.
- Improve problem-solving and troubleshooting skills.
- Build a foundation for more advanced DevOps automation.

## Technologies Used

| Technology | Purpose |
|---|---|
| Bash | Writing and executing automation scripts |
| Linux (Ubuntu) | Operating environment |
| Systemd | Managing and checking system services |
| Git | Version control |
| GitHub | Hosting and managing the project |

## Projects Included

### 1. Project Directory Setup

**Script:** `project-setup.sh`

**Problem it solves:**

When starting a new application or development project, developers often need to create several directories and configuration files manually.

Doing this repeatedly can become time-consuming.

**Solution:**

This script automates the creation of a basic project directory structure.

It creates the following directories and files:

```text
bash-assignment/
│
├── app/
│
├── config/
│   └── app.conf
│
├── logs/
│   └── app.log
│
├── backups/
│
└── scripts/
```

**How it works:**

- Uses `mkdir -p` to create multiple directories.
- Uses `touch` to create configuration and log files.
- Uses a Bash variable to define the project directory name.
- Displays a confirmation message when the setup is complete.

**Run the script:**

```bash
./project-setup.sh
```

**What I learned:**

- Bash variables.
- Directory creation.
- File creation.
- Using commands together in an automated script.

### 2. System Health Check

**Script:** `health-check.sh`

**Problem it solves:**

Linux servers depend on important background services to perform their daily operations.

For example, SSH allows remote access, Docker manages containers, and Cron handles scheduled tasks.

Manually checking each service can become repetitive, especially when managing multiple systems.

**Solution:**

This script checks the status of three important Linux services:

- SSH
- Docker
- Cron

It uses `systemctl` to determine whether each service is running and displays the result.

**Example output:**

```text
===== SYSTEM HEALTH CHECK =====

ssh: RUNNING
docker: RUNNING
cron: RUNNING

================================
```

The output above is an illustration of a successful check. Actual results depend on the services installed and running on the system.

**How it works:**

- Stores service names in a Bash array.
- Uses a `for` loop to go through each service.
- Uses `systemctl is-active --quiet` to check service status.
- Uses an `if/else` statement to display the result.

**Run the script:**

```bash
./health-check.sh
```

**What I learned:**

- Bash arrays.
- For loops.
- Conditional statements.
- Checking Linux service status.
- Using `systemctl` for service management.

### 3. Server Monitoring

**Script:** `server-monitor.sh`

**Problem it solves:**

System administrators and DevOps engineers need to understand the condition of their servers.

Important information such as disk usage, available memory, CPU load, and uptime helps identify potential system problems.

Checking these details individually requires running several terminal commands.

**Solution:**

This script combines multiple Linux commands into one simple monitoring tool.

It collects and displays:

| Information | Linux Command | Purpose |
|---|---|---|
| Hostname | `hostname` | Identifies the server |
| Server uptime | `uptime -p` | Shows how long the system has been running |
| Disk usage | `df -h /` | Displays disk space usage for the root filesystem |
| Memory usage | `free -h` | Displays total, used and available memory |
| CPU load | `uptime` | Displays system load averages |

**Example output:**

```text
===== SERVER MONITORING =====

Hostname: ubuntu-server

Server Uptime:
up 2 hours, 15 minutes

-----------------------------

Disk Usage:
Filesystem      Size  Used Avail Use%
/dev/sda2        50G   18G   30G  38%

-----------------------------

Memory Usage:
               total   used   free
Mem:             8Gi   2.1Gi  4.5Gi

-----------------------------

CPU Load:
12:30:00 up 2:15, 1 user, load average: ...

-----------------------------

Monitoring completed!
```

*Note: This is illustrative output. Actual values will depend on the machine running the script.*

**How it works:**

- Uses `hostname` to retrieve the system hostname.
- Uses `uptime -p` to display server uptime.
- Uses `df -h` to check disk usage.
- Uses `free -h` to display memory information.
- Uses `uptime` to retrieve system load averages.

**Run the script:**

```bash
./server-monitor.sh
```

**What I learned:**

- Using Linux system monitoring commands.
- Capturing and displaying system information.
- Combining multiple commands in one Bash script.
- Understanding basic server resource monitoring.

## Getting Started

### Prerequisites

To run these scripts, you need:

- A Linux operating system (Ubuntu recommended).
- Access to a terminal.
- Bash installed.
- Basic knowledge of Linux commands.

The health-check script uses `systemctl`, so it requires a systemd-based Linux environment.

### 1. Clone the Repository

Open your terminal and run:

```bash
git clone https://github.com/Iriase-Abumen/Bash-Projects.git
```

### 2. Navigate into the Project

```bash
cd Bash-Projects
```

### 3. Give the Scripts Execution Permission

Run:

```bash
chmod +x project-setup.sh health-check.sh server-monitor.sh
```

This allows you to execute the scripts directly.

### 4. Run the Scripts

To create a project directory:

```bash
./project-setup.sh
```

To check system services:

```bash
./health-check.sh
```

To monitor server resources:

```bash
./server-monitor.sh
```




- Logging script execution results.

## Conclusion

These projects represent my practical introduction to Bash scripting and Linux automation.

Although they are relatively simple, they address everyday tasks that Linux administrators and DevOps engineers encounter.

My focus is not just on writing scripts but also on understanding the problems they solve and how they can be improved to support more efficient system administration.

This repository will serve as a growing collection of my hands-on Bash projects as I progress towards becoming a DevOps and Cloud Engineer.


**Repository:** [Bash-Projects](https://github.com/Iriase-Abumen/Bash-Projects)
