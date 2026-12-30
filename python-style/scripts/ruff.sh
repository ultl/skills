#!/usr/bin/env bash
# Run ruff with the version this repo pins, installing it if needed.
# Usage: ruff.sh check path/to/file.py
#
# Never installs into the system Python or the repo's own environment: the fallback
# is a private copy in ~/.cache/python-style, so it is safe to run in any repo.
set -euo pipefail

root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)

# A ruff already installed for this project always wins.
for dir in "$PWD" "$root"; do
  for venv in .venv venv; do
    if [ -x "$dir/$venv/bin/ruff" ]; then
      exec "$dir/$venv/bin/ruff" "$@"
    fi
  done
done

pinned_version() {
  local dir file
  for dir in "$PWD" "$root"; do
    for file in "$dir/uv.lock" "$dir/poetry.lock"; do
      [ -f "$file" ] && awk -F'"' '/^name = "ruff"$/ {found=1; next} found && /^version = / {print $2; exit}' "$file"
    done
    for file in "$dir"/requirements*.txt; do
      [ -f "$file" ] && sed -nE 's/^ruff==([0-9.]+).*/\1/p' "$file"
    done
    file="$dir/.pre-commit-config.yaml"
    [ -f "$file" ] && awk '/ruff-pre-commit/ {found=1; next} found && /rev:/ {gsub(/[v"\047]/, "", $2); print $2; exit}' "$file"
  done
  return 0
}
version=$(pinned_version | sed -n '1p')

if command -v ruff >/dev/null 2>&1; then
  if [ -z "$version" ] || [ "$(ruff --version | awk '{print $2}')" = "$version" ]; then
    exec ruff "$@"
  fi
fi

# uvx fetches ruff alone; `uv run` would first install every dependency of the project.
if command -v uvx >/dev/null 2>&1; then
  exec uvx "ruff${version:+@$version}" "$@"
fi

cache="${XDG_CACHE_HOME:-$HOME/.cache}/python-style/ruff-${version:-latest}"
if [ ! -x "$cache/bin/ruff" ]; then
  echo "Installing ruff ${version:-latest} into $cache" >&2
  python3 -m venv "$cache" >&2
  "$cache/bin/pip" install --quiet --disable-pip-version-check "ruff${version:+==$version}" >&2
fi
exec "$cache/bin/ruff" "$@"
