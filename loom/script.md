# Task 1 - Gitea Local Setup & Understanding
## Loom Video Script

Hello, in this video I will explain my work for DevOps Internship Task 1, which was Gitea Local Setup and Understanding.

### 1. What I understood about Gitea

Gitea is an open-source, self-hosted Git service. It provides functionality for hosting Git repositories and managing repositories, users, issues, and pull requests.

For this task, my objective was to understand the Gitea project at a basic level, build it from source, and run it locally without using Docker.

### 2. What I understood from the repository structure

I cloned the official Gitea repository from GitHub.

Some of the important directories I explored were:

- `cmd/` for application and command entry points.
- `models/` for data and database models.
- `modules/` for shared internal functionality.
- `routers/` for HTTP routes and request handling.
- `services/` for application and business services.
- `templates/` for server-side UI templates.
- `web_src/` for frontend source code.
- `public/` for public/static assets.
- `tests/` for automated tests.
- `docs/` for project documentation.

Some important files are `main.go`, `go.mod`, `package.json`, and `Makefile`.

I understood that Gitea has a Go backend along with frontend code and therefore requires both Go and frontend build tooling.

### 3. Steps I followed to run Gitea locally

I used Ubuntu 24.04.4 LTS through WSL on Windows 11.

First, I checked my development environment and installed the required tools.

My environment included:

- Git 2.43.0
- Go 1.26.7
- Node.js 22.23.2
- npm 10.9.8
- pnpm 11.21.0
- Make 4.3

I then cloned the Gitea repository using Git.

After reviewing the project structure, I built Gitea from source using:

`TAGS="bindata sqlite sqlite_unlock_notify" make build`

The build completed successfully.

I then started Gitea without Docker using:

`./gitea web`

Gitea started successfully on:

`http://localhost:3000`

I opened this address in Chrome and completed the initial configuration using SQLite3.

After creating the local administrator account, I reached the Gitea dashboard successfully.

### 4. Verification

To verify that the local Gitea installation was actually functioning as a Git server, I created a test repository called `task-1-verification`.

I then created a small local Git repository, added a verification file, committed it, and pushed it to the local Gitea server.

The push completed successfully, which verified that the locally running Gitea instance could receive Git repositories and commits.

### 5. Issues I faced

One issue I encountered was that after running `./gitea web`, the terminal remained occupied by the running Gitea server and continued displaying HTTP request logs.

I initially tried to use that same terminal for other commands, but it was being used by the running server.

I resolved this by keeping Gitea running in the first terminal and opening a second WSL terminal for other commands.

### 6. What I learned

From this task, I learned how to work with a large open-source project, understand its basic repository structure, install development dependencies, build an application from source, and run it locally without Docker.

I also learned how SQLite can be used for a local Gitea installation and how to verify that a locally hosted Git service can accept Git pushes.

Finally, I learned the importance of keeping the official project repository separate from my personal internship submission repository.

That completes my Task 1 work.

