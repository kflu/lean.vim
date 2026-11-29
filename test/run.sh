#!/usr/bin/env bash
# Run the lean.vim test suite.
#
#   test/run.sh                 fixture + ftplugin tests
#   test/run.sh --corpus [DIR]  also the corpus test (see test/corpus/run.sh)
#
# Needs: bash and Vim 8.1+ with +eval +syntax (python3 for --corpus).
# Vim runs with no user config: -u NONE and 'runtimepath' = plugin + $VIMRUNTIME.
# Environment: VIM_BIN (default vim).
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
VIM_BIN=${VIM_BIN:-vim}
status=0
tmp=$(mktemp -d "${TMPDIR:-/tmp}/lean-vim-test.XXXXXX")
trap 'rm -rf "$tmp"' EXIT
export LEAN_VIM_ROOT=$ROOT

# Isolated Vim: no vimrc/plugins/viminfo/swap, UTF-8, only this plugin.
run_vim() {
  "$VIM_BIN" -Nu NONE -i NONE -n -es \
    --cmd 'set encoding=utf-8 fileencodings=utf-8 fileformats=unix' \
    --cmd 'let &rtp = escape($LEAN_VIM_ROOT, "\\,") . "," . $VIMRUNTIME' \
    "$@" </dev/null >/dev/null 2>&1 || true
}

report() { # name outfile
  if [[ ! -s $2 ]]; then
    echo "$1: ERROR: no output (needs Vim 8.1+ with +eval +syntax: $VIM_BIN)"
    status=1; return
  fi
  grep -v '^[0-9]* checks' "$2" || true
  local summary; summary=$(tail -n 1 "$2")
  echo "$1: $summary"
  [[ $summary == *" 0 failures" ]] || status=1
}

LEAN_TEST_OUT=$tmp/highlight.out run_vim -c 'filetype plugin on' -c 'syntax on' \
  -S "$ROOT/test/highlight/run.vim" -- "$ROOT"/test/highlight/*.lean
report highlight "$tmp/highlight.out"

# ftplugin.vim sets up 'runtimepath' and :filetype itself.
LEAN_TEST_OUT=$tmp/ftplugin.out run_vim -S "$ROOT/test/ftplugin.vim"
report ftplugin "$tmp/ftplugin.out"

if [[ ${1:-} == --corpus ]]; then
  "$ROOT/test/corpus/run.sh" "${@:2}" || status=1
fi

exit $status
