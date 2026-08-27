#!/bin/bash

# Exit on errors, unset variables, and pipeline failures.
set -euo pipefail

REQUIRED_PORT=3000

echo "========================================"
echo "        Gitea Local Setup Script"
echo "========================================"

# --------------------------------------------------
# 1. Verify the script is running from the
#    Gitea project directory
# --------------------------------------------------

if [[ ! -f "go.mod" || ! -f "Makefile" || ! -f "main.go" ]]; then
    echo "[ERROR] This script must be run from the Gitea project directory."
    echo "[INFO] Current directory: $(pwd)"
    echo "[INFO] Required files: go.mod, Makefile, main.go"
    exit 1
fi

echo "[OK] Running from Gitea project directory:"
echo "     $(pwd)"

# --------------------------------------------------
# 2. Check required tools
# --------------------------------------------------

echo
echo "[INFO] Checking required tools..."

REQUIRED_TOOLS=("git" "go" "node" "npm" "pnpm" "make")

for tool in "${REQUIRED_TOOLS[@]}"; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "[ERROR] Required tool not found: $tool"
        echo "[INFO] Please install '$tool' and run the script again."
        exit 1
    fi

    echo "[OK] $tool is installed"
done

# --------------------------------------------------
# 3. Display dependency versions
# --------------------------------------------------

echo
echo "[INFO] Dependency versions:"

echo "Git:    $(git --version)"
echo "Go:     $(go version)"
echo "Node:   $(node --version)"
echo "npm:    $(npm --version)"
echo "pnpm:   $(pnpm --version)"
echo "Make:   $(make --version | head -n 1)"

# --------------------------------------------------
# 4. Check whether port 3000 is already in use
# --------------------------------------------------

echo
echo "[INFO] Checking port ${REQUIRED_PORT}..."

if ! command -v ss >/dev/null 2>&1; then
    echo "[ERROR] 'ss' command is not available."
    echo "[INFO] Cannot verify whether port ${REQUIRED_PORT} is in use."
    exit 1
fi

if ss -ltn "sport = :${REQUIRED_PORT}" | grep -q ":${REQUIRED_PORT}"; then
    echo "[ERROR] Port ${REQUIRED_PORT} is already in use."
    echo "[INFO] Stop the process using port ${REQUIRED_PORT} and run the script again."
    exit 1
fi

echo "[OK] Port ${REQUIRED_PORT} is available."

# --------------------------------------------------
# 5. Build Gitea
# --------------------------------------------------

echo
echo "[INFO] Building Gitea from source..."
echo "[INFO] This may take some time."

if ! TAGS="bindata sqlite sqlite_unlock_notify" make build; then
    echo "[ERROR] Gitea build failed."
    exit 1
fi

echo "[OK] Gitea build completed successfully."

# --------------------------------------------------
# 6. Verify Gitea binary
# --------------------------------------------------

echo
echo "[INFO] Checking Gitea binary..."

if [[ ! -f "./gitea" ]]; then
    echo "[ERROR] Gitea binary was not created."
    exit 1
fi

if [[ ! -x "./gitea" ]]; then
    echo "[ERROR] Gitea binary exists but is not executable."
    exit 1
fi

echo "[OK] Gitea binary found:"
ls -lh ./gitea

# --------------------------------------------------
# 7. Start Gitea web server
# --------------------------------------------------

echo
echo "[INFO] Starting Gitea web server..."
echo "[INFO] Local URL: http://localhost:${REQUIRED_PORT}"
echo
echo "Press Ctrl+C to stop Gitea."

exec ./gitea web

