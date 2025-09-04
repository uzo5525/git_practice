#!/usr/bin/env bash
set -e

echo "[CHECKLIST] Starting checks..."

echo "[1/6] Python deps"
python3 -m pip install -r requirements.txt >/dev/null 2>&1 || true
python3 -c "import pytest" && echo " - pytest import OK"

echo "[2/6] Run tests"
pytest -q || { echo "Tests failed"; exit 1; }

echo "[3/6] Remote type"
git remote -v | sed -n '1,2p'

echo "[4/6] Branch info"
git branch --show-current || true

echo "[5/6] Last 3 commits"
git log --oneline -3 || true

echo "[6/6] SSH to GitHub (dry)"
ssh -T git@github.com || true

echo "[DONE]"
