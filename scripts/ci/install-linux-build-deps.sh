#!/usr/bin/env bash
# CI runner only: check native requirements before attempting package setup.
set -euo pipefail
[[ "$(uname -s)" == "Linux" ]] || exit 0
if pkg-config --exists gtk+-3.0 webkit2gtk-4.1 ayatana-appindicator3-0.1 librsvg-2.0 xdo libseccomp; then
  exit 0
fi
prefix=()
if [[ "$(id -u)" != 0 ]]; then prefix=(sudo); fi
"${prefix[@]}" apt-get -o Acquire::http::Timeout=15 update
"${prefix[@]}" apt-get install -y libgtk-3-dev libwebkit2gtk-4.1-dev libayatana-appindicator3-dev librsvg2-dev libxdo-dev libseccomp-dev
