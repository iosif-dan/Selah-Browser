#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel 2>/dev/null)" || {
    echo "Run this script from inside a Git repository." >&2
    exit 1
}

git -C "$repo_root" config core.hooksPath .githooks
echo "Git hooks enabled: $repo_root/.githooks"
echo "Make sure clang-format is installed and available on PATH."
