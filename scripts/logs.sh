#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/_files.sh"

SERVICE="${1:-mysql}"
docker compose -p "$PROJECT_NAME" "${FILES[@]}" logs -f "$SERVICE"
