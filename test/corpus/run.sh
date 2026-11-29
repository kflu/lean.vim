#!/usr/bin/env bash
# Corpus test: compare syntax/lean.vim against a reference Lean lexer on
# every character of a tree of .lean files.
#
#   test/corpus/run.sh [DIR...]   default: src/ of the Lean toolchain found
#                                 via `lean` on PATH or elan's default install
#
# Needs: bash, Vim 8.1+ (+eval +syntax), python3, and POSIX find/xargs.
# Environment: VIM_BIN (default vim), PYTHON (default python3),
#              JOBS (default: number of CPUs),
#              REPORT (default $TMPDIR/lean-vim-corpus-report.txt).
set -euo pipefail

HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
VIM_BIN=${VIM_BIN:-vim}
PYTHON=${PYTHON:-python3}
JOBS=${JOBS:-$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 4)}
REPORT=${REPORT:-${TMPDIR:-/tmp}/lean-vim-corpus-report.txt}

if [[ $# -eq 0 ]]; then
  prefix=
  for lean in lean "$HOME/.elan/bin/lean"; do
    prefix=$("$lean" --print-prefix 2>/dev/null) && break || prefix=
  done
  [[ -n $prefix && -d $prefix/src ]] || {
    echo "corpus: no DIR given and no Lean toolchain found; skipping"; exit 0; }
  set -- "$prefix/src"
fi

tmp=$(mktemp -d "${TMPDIR:-/tmp}/lean-vim-corpus.XXXXXX")
trap 'rm -rf "$tmp"' EXIT

total=$(( $(find "$@" -name '*.lean' -type f | wc -l) ))
[[ $total -gt 0 ]] || { echo "corpus: no .lean files under $*"; exit 1; }
echo "corpus: highlighting $total files with $JOBS jobs..."

# One Vim per batch of files, JOBS at a time; each writes its own dump.
export VIM_BIN LEAN_VIM_ROOT=$ROOT LEAN_CORPUS_HERE=$HERE LEAN_CORPUS_TMP=$tmp
find "$@" -name '*.lean' -type f -print0 |
  xargs -0 -n $(( (total + JOBS - 1) / JOBS )) -P "$JOBS" sh -c '
    LEAN_DUMP_OUT=$(mktemp "$LEAN_CORPUS_TMP/dump.XXXXXX") || exit 1
    export LEAN_DUMP_OUT
    "$VIM_BIN" -Nu NONE -i NONE -n -es \
      --cmd "set encoding=utf-8 fileencodings=utf-8 fileformats=unix" \
      -S "$LEAN_CORPUS_HERE/dump.vim" -- "$@" </dev/null >/dev/null 2>&1 || true
  ' sh

set -- "$tmp"/dump.*
[[ -s $1 ]] || { echo "corpus: Vim produced no output (needs Vim 8.1+ with +eval +syntax)"; exit 1; }
"$PYTHON" -I "$HERE/check.py" "$ROOT/syntax/lean.vim" "$REPORT" "$@"
