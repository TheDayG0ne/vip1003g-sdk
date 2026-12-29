#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p work
OSSK="ossk/kreatv-kit-oss_4.2_st40.tgz"
[ -f "$OSSK" ] || { echo "Missing $OSSK. Run scripts/download-ossk.sh first." >&2; exit 1; }
echo "Extracting OSSK..."
tar -xzf "$OSSK" -C work
echo "Extracting toolchain..."
mkdir -p work/toolchain
tar -xjf work/kreatv-kit-oss_4.2_st40/toolchain_st40_2.1.2.1.tar.bz2 -C work
echo "OK. Toolchain: work/toolchain/st40/2.1.2.1/bin/sh4-motorola-linux-uclibc-gcc"
