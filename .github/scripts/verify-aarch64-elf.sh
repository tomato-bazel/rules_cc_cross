#!/usr/bin/env bash
set -euo pipefail

artifact=$1
header=$(od -An -v -tx1 -N20 "$artifact" | tr -d '[:space:]')

# ELF magic, ELF64, little endian, current version; ET_EXEC and EM_AARCH64.
if [[ ${#header} != 40 || $header != 7f454c46020101*0200b700 ]]; then
    printf 'Expected a 64-bit little-endian AArch64 ELF executable: %s (header %s)\n' "$artifact" "$header" >&2
    exit 1
fi
