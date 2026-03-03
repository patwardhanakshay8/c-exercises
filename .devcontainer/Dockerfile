FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

RUN apt update && apt install -y \
    build-essential \
    gdb \
    valgrind \
    clang-format \
    && apt clean

WORKDIR /workspace