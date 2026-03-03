# C Development Setup

What it includes:

- GCC
- GDB
- Valgrind
- Docker-based Dev Container
- VSCode

---

# 🐳 Containerized Development Environment

This project uses a **Dev Container** to provide a clean, isolated Linux-based C development environment.

This setup is:

- OS-agnostic (macOS, Linux, Windows)
- Fully isolated
- Reproducible
- Production-grade
- Portable across machines


It works on:

- macOS
- Linux
- Windows (with WSL2)

---

# Why Use a Dev Container?

C tooling behaves differently across operating systems.

By using a container:

- We standardize on Ubuntu 24.04
- We get real GCC
- We get fully working Valgrind
- We get consistent debugging behavior
- We eliminate host OS inconsistencies

---

# 🧱 What Runs Inside the Container?

The container includes:

- Ubuntu 24.04
- build-essential (GCC toolchain)
- GDB
- Valgrind
- Make
- Git
- clang-format

Your source code lives on your host machine.

The compiler, debugger, and tooling run inside the container.

---

# 🖥️ Container Runtime Options

It works with any compatible container runtime, including:

- Docker Desktop
- Docker Engine (Linux native)
- Rancher Desktop
- Colima
- Podman (with Docker compatibility enabled)

As long as your system supports Docker-compatible containers, this environment will work.

---

# 🚀 How to Start the Environment

## Prerequisites

- A Docker-compatible container runtime installed
- VSCode installed
- VSCode "Dev Containers" extension installed

## First Time Setup

1. Open this folder in VSCode
2. Press `Cmd/Ctrl + Shift + P`
3. Select:

   Dev Containers: Reopen in Container

VSCode will:

- Build the container image
- Install required packages
- Launch the Linux environment
- Open the project inside it

This takes a few minutes only on the first run.

---

# 🔁 Next run onwards

1. Start your container runtime (Docker, Colima, etc.)
2. Open this project in VSCode

VSCode will automatically reconnect to the existing container.

If it does not:

Cmd/Ctrl + Shift + P  
→ Dev Containers: Reopen in Container

No reinstall is required.
The container persists between sessions.

---

# 🛠 Build & Run

Default file (main.c):

make run

Run a specific file:

make run FILE=src/hello-world/hello-world.c

Debug:

make debug FILE=...

Memory check:

make valgrind FILE=...

---

# 📂 Project Structure

.devcontainer/     → Container definition  
.vscode/           → Debug + build configuration  
src/               → C source files  
Makefile           → Build automation  

---
