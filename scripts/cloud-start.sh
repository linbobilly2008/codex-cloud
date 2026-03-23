#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [[ ! -f .env ]]; then
  cp .env.example .env
  echo "[cloud-start] .env not found. Created from .env.example"
fi

PROJECT_DIR="$(grep '^PROJECT_DIR=' .env | cut -d '=' -f2- || true)"
if [[ -z "${PROJECT_DIR}" ]]; then
  PROJECT_DIR="kdesign-main"
fi
if [[ ! -d "${PROJECT_DIR}" ]]; then
  echo "[cloud-start] PROJECT_DIR '${PROJECT_DIR}' not found. Check .env" >&2
  exit 1
fi

# Build and start in detached mode
if command -v docker >/dev/null 2>&1; then
  docker compose up -d --build
else
  echo "[cloud-start] Docker is required but not installed." >&2
  exit 1
fi

echo "[cloud-start] Service started. Check logs with: docker compose logs -f app"
