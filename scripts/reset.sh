#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/_files.sh"

echo "This will REMOVE containers and the named volume. Continue? [y/N]"
read -r ans
[[ "$ans" == "y" || "$ans" == "Y" ]] || { echo "Aborted."; exit 1; }

docker compose -p "$PROJECT_NAME" "${FILES[@]}" down -v --remove-orphans
