#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p ossk
echo "Downloading KreaTV 4.2 ST40 OSSK (~281MB)..."
wget -c -O ossk/kreatv-kit-oss_4.2_st40.tgz \
  "https://sourceforge.net/projects/vip19x0.arris/files/ST40/KreaTV%204.2/kreatv-kit-oss_4.2_st40.tgz/download"
echo "Done: ossk/kreatv-kit-oss_4.2_st40.tgz"
