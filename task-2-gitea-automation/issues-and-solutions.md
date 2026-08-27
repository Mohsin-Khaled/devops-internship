# Task 2 - Issues and Solutions

## Issue 1: Existing Gitea Server Occupied Port 3000

### Problem

The existing Gitea server was already running on port 3000.

### Solution

The script checks port 3000 before starting Gitea and displays a clear error if the port is already in use.

### Result

The script exits safely instead of attempting to start another Gitea server on the same port.

## Issue 2: Running the Script from the Wrong Directory

### Problem

The script must operate from the Gitea project directory.

### Solution

The script checks for required project files such as `go.mod`, `Makefile`, and `main.go`.

### Result

If the script is executed from another directory, it exits with a clear error message.

