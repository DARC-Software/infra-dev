#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/_files.sh"

docker compose -p "$PROJECT_NAME" "${FILES[@]}" restart
docker compose -p "$PROJECT_NAME" "${FILES[@]}" ps
