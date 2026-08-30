FROM mcr.microsoft.com/devcontainers/python:3.11-bullseye

RUN apt-get update && apt-get install -y --no-install-recommends \
    make git curl jq terraform \
    && rm -rf /var/lib/apt/lists/*

# OPA
RUN curl -L -o /usr/local/bin/opa https://openpolicyagent.org/downloads/latest/opa_linux_amd64_static \
    && chmod +x /usr/local/bin/opa

WORKDIR /workspace
