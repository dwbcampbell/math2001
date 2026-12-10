#!/usr/bin/env bash
# Sets up a fresh dev container for this repository. Run from the repository root.
set -euo pipefail

# elan installs and selects Lean versions. With no default toolchain, it uses
# the version named in this repository's lean-toolchain file.
if ! command -v elan >/dev/null 2>&1 && [ ! -x "$HOME/.elan/bin/elan" ]; then
  curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
    | sh -s -- -y --default-toolchain none
fi
export PATH="$HOME/.elan/bin:$PATH"

# Download precompiled Mathlib instead of compiling it, then build the book's
# own library and the autograder.
lake exe cache get
lake build Library
lake build AutograderLib
