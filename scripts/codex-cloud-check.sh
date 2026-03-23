#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

echo "[check] workspace: ${ROOT_DIR}"

required_files=(
  ".env.example"
  "docker-compose.yml"
  "Dockerfile"
  "kdesign-main/package.json"
)

for f in "${required_files[@]}"; do
  if [[ -f "${f}" ]]; then
    echo "[ok] ${f}"
  else
    echo "[missing] ${f}" >&2
    exit 1
  fi
done

if [[ ! -f ".env" ]]; then
  cp .env.example .env
  echo "[fix] .env created from .env.example"
else
  echo "[ok] .env exists"
fi

echo
echo "Codex Cloud settings (copy into UI):"
echo "- Install command: cd kdesign-main && npm install"
echo "- Start command: cd kdesign-main && npm start"
echo "- Environment variables:"
echo "  PROJECT_DIR=kdesign-main"
echo "  APP_PORT=8000"
echo "  CONTAINER_PORT=8000"
echo "  APP_START_CMD=npm start"
