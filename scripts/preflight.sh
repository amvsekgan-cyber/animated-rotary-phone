#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v docker >/dev/null 2>&1; then
  echo "[preflight] ERROR: docker not found in PATH"
  echo "[preflight] Install Docker Engine + Compose plugin and rerun: make up"
  exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "[preflight] ERROR: docker compose plugin is unavailable"
  exit 1
fi

if ! docker info >/dev/null 2>&1; then
  echo "[preflight] ERROR: docker daemon is not running or inaccessible"
  exit 1
fi

echo "[preflight] OK: Docker is ready"
