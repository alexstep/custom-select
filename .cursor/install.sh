#!/usr/bin/env bash
set -euo pipefail

if ! command -v bun >/dev/null 2>&1; then
  curl -fsSL https://bun.sh/install | bash -s "bun-v1.4.5"
  sudo ln -sf "${HOME}/.bun/bin/bun" /usr/local/bin/bun
  sudo ln -sf "${HOME}/.bun/bin/bunx" /usr/local/bin/bunx
fi

bun install --frozen-lockfile
bunx playwright install --with-deps chromium
