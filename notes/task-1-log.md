
# Task 1 Progress

## Environment
- OS: Ubuntu 24.04.4 LTS on WSL
- Git: 2.43.0
- Go: 1.26.7
- Node.js: 22.23.2
- npm: 10.9.8
- pnpm: 11.21.0
- Make: 4.3

## Repository
- Repository: https://github.com/go-gitea/gitea
- Local branch: main
- Remote: origin
- Current commit: 90c43e8e78
- Working tree: clean

## Completed
- [x] Prepared WSL environment
- [x] Installed required build dependencies
- [x] Cloned Gitea repository
- [x] Reviewed basic repository structure

## Next
- [ ] Build Gitea from source
- [ ] Run Gitea locally
- [ ] Verify through browser
- [ ] Set up GitHub fork/repository workflow
- [ ] Create Pull Request
- [ ] Record Loom
- [ ] Submit in Submission channel

## Build Result

Command used:
TAGS="bindata sqlite sqlite_unlock_notify" make build

Result:
- Build completed successfully.
- Exit code: 0
- Generated executable: gitea
- Executable size: approximately 117 MB
- Gitea version: 1.28.0+dev-414-g90c43e8e78
- Go toolchain used during build: go1.27.0
- Build tags: bindata, sqlite, sqlite_unlock_notify
# Task 1 Progress

## Local Gitea Installation and Verification

- Started Gitea using `./gitea web`.
- Gitea started successfully on `http://localhost:3000`.
- Completed the initial configuration using SQLite3.
- SQLite database path:
  `/home/mohsin/devops-internship/task-1-gitea-local-setup/gitea/data/gitea.db`
- Created the local administrator account.
- Successfully accessed the Gitea web interface through Chrome.
- Verified that the local Gitea instance is running without Docker.
- Screenshot evidence:
  `screenshots/04-gitea-installation-page.png`
  `screenshots/05-gitea-installed.png`

## Git Functionality Verification

- Created a local Gitea repository: `mohsin68/task-1-verification`.
- Created a test Git repository locally.
- Added `verification.txt`.
- Created a Git commit: `Add Gitea verification file`.
- Added the local Gitea repository as the Git remote.
- Successfully authenticated with the local Gitea instance.
- Successfully pushed the `main` branch to Gitea.
- Verified that Gitea accepted the Git objects and created the remote branch.

Result:
The locally built Gitea instance successfully functions as a Git hosting server.
