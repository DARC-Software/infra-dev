#!/usr/bin/env bash
set -euo pipefail
# cd to repo root
cd "$(dirname "$0")/.."

# Load project name from .env (Compose will read it too, but we want it here for -p)
PROJECT_NAME="${COMPOSE_PROJECT_NAME:-infra_dev}"

# Build the compose file list
FILES=(-f compose/docker-compose.base.yml -f compose/docker-compose.db.yml)

# Optional OS overrides
if [[ "${OSTYPE:-}" == darwin* && -f compose/overrides/docker-compose.macos.yml ]]; then
  FILES+=(-f compose/overrides/docker-compose.macos.yml)
elif [[ "${OSTYPE:-}" == linux-gnu* && -f compose/overrides/docker-compose.linux.yml ]]; then
  FILES+=(-f compose/overrides/docker-compose.linux.yml)
fi
