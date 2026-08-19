#!/usr/bin/env bash
# Idempotent dependency refresh for the ExecFunc documentation site.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

# venv support ships in the environment snapshot; recover it if a bare base image is used.
if ! python3 -c "import ensurepip" >/dev/null 2>&1; then
  if command -v sudo >/dev/null 2>&1; then
    sudo apt-get update -qq
    sudo apt-get install -y -qq python3-venv
  fi
fi

python3 -m venv .venv
.venv/bin/pip install --upgrade pip --quiet
.venv/bin/pip install --quiet -r .cursor/requirements.txt

echo "install.sh: ExecFunc docs toolchain ready ($(.venv/bin/mkdocs --version))"
