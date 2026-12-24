#!/usr/bin/env bash
set -euo pipefail

command -v godot >/dev/null
godot --version
command -v python3 >/dev/null
test -x /home/runner/run.sh
test -d /home/runner/externals

packages=(
  libfontconfig1
  xvfb
  xauth
  mesa-vulkan-drivers
  libvulkan1
  vulkan-tools
  libxcursor1
  libxi6
  libxinerama1
  libxkbcommon0
)

for pkg in "${packages[@]}"; do
  status="$(dpkg-query -W -f='${Status}' "$pkg" 2>/dev/null || true)"
  if [[ "$status" != *"install ok installed"* ]]; then
    echo "missing package: $pkg" >&2
    exit 1
  fi
done

echo "image verification passed"
