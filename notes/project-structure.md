# Gitea Project Structure

## Overview

Gitea is an open-source, self-hosted Git service. The repository contains a Go backend along with web frontend code and build tooling.

## Important Directories

- `cmd/` - Command and application entry points.
- `models/` - Data and database models.
- `modules/` - Shared/internal application functionality.
- `routers/` - HTTP routes and request handling.
- `services/` - Application/business services.
- `templates/` - Server-side UI templates.
- `web_src/` - Frontend source code.
- `public/` - Public/static assets.
- `tests/` - Automated tests.
- `docs/` - Project documentation.
- `custom/` - Custom configuration and related files.

## Important Files

- `main.go` - Main Go application entry point.
- `go.mod` - Go module and dependency definition.
- `go.sum` - Go dependency checksums.
- `package.json` - Frontend/Node project configuration.
- `pnpm-lock.yaml` - Locked frontend dependency versions.
- `Makefile` - Build and development commands.

## Initial Understanding

Gitea is a multi-part application. The backend is primarily written in Go, while the web frontend uses JavaScript/TypeScript tooling. The Makefile coordinates build and development tasks.
