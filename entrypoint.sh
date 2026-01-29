#!/usr/bin/env bash
set -euo pipefail

echo "[entrypoint] starting"

# Ensure required dirs exist (ComfyUI uses these by default)
mkdir -p /workspace/ComfyUI
mkdir -p /workspace/ComfyUI/input /workspace/ComfyUI/output /workspace/ComfyUI/temp
mkdir -p /workspace/ComfyUI/user/default/workflows

# Copy packaged workflows (if present) into ComfyUI workflows folder
if [ -d "/app/workflows" ]; then
  cp -f /app/workflows/*.json /workspace/ComfyUI/user/default/workflows/ 2>/dev/null || true
fi

echo "[entrypoint] ready"

python -u /app/handler.py

