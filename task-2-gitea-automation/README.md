# Task 2 - Automate Local Project Setup

## Objective

Create a shell script that automates the local setup, build, and execution of Gitea without Docker.

## Script

The automation script is:

`setup-gitea.sh`

It performs the following steps:

1. Verifies that the script is being run from the Gitea project directory.
2. Checks that required tools are installed.
3. Displays dependency versions.
4. Checks whether port 3000 is already in use.
5. Builds Gitea from source.
6. Verifies that the Gitea binary was created and is executable.
7. Starts the Gitea web server.
8. Displays the local URL: `http://localhost:3000`.

## Required Tools Checked

- Git
- Go
- Node.js
- npm
- pnpm
- Make

## Build Command

```bash
TAGS="bindata sqlite sqlite_unlock_notify" make build

