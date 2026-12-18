#!/usr/bin/env bash
set -euo pipefail
command -v lb >/dev/null || { echo 'Install live-build first'; exit 1; }
mkdir -p output
lb config --distribution trixie --architectures amd64 --binary-images iso-hybrid --debian-installer none --archive-areas 'main contrib non-free-firmware' --bootappend-live 'boot=live components quiet'
if [[ $(id -u) -eq 0 ]]; then
  lb build
else
  sudo lb build
fi
find . -maxdepth 1 -name '*.iso' -exec mv -v {} output/ \;
