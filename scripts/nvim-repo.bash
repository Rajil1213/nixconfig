#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APPNAME="nvim-repo"
CONFIG_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/${APPNAME}-config.XXXXXX")"
cleanup() {
  rm -rf "$CONFIG_ROOT"
}
trap cleanup EXIT

mkdir -p "$CONFIG_ROOT"
ln -s "$ROOT_DIR/config/nvim" "$CONFIG_ROOT/$APPNAME"

export NVIM_APPNAME="$APPNAME"
export XDG_CONFIG_HOME="$CONFIG_ROOT"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

exec nvim "$@"
