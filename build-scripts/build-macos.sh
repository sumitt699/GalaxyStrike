#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

if ! command -v cmake >/dev/null 2>&1; then
  echo "CMake not found. Install it with Homebrew (brew install cmake) or MacPorts."
  exit 1
fi

if ! command -v pkg-config >/dev/null 2>&1 && [ ! -x /opt/local/bin/pkg-config ]; then
  echo "pkg-config not found. Install pkg-config, then ensure Raylib is installed."
  exit 1
fi

if command -v pkg-config >/dev/null 2>&1; then
  PKG_CONFIG_CMD="$(command -v pkg-config)"
else
  PKG_CONFIG_CMD="/opt/local/bin/pkg-config"
fi

if ! "$PKG_CONFIG_CMD" --exists raylib; then
  echo "Raylib was not found by pkg-config."
  echo "Homebrew: brew install raylib cmake pkg-config"
  echo "MacPorts: sudo port install raylib cmake pkgconfig"
  exit 1
fi

export PKG_CONFIG_PATH="/opt/local/lib/pkgconfig:/opt/local/share/pkgconfig:${PKG_CONFIG_PATH:-}"
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release -j

echo
echo "Build complete: ./build/GalaxyStrike"
./build/GalaxyStrike
