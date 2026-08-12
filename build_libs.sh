#!/bin/bash

set -e

echo "Building MapLibre Native Qt Dependencies"

cd libs/maplibre-native-qt

echo "[1/3] Configure CMake Build..."
cmake -B build -S . -DCMAKE_INSTALL_PREFIX="../install" -DMLN_WITH_METAL=ON -DMLN_WITH_OPENGL=OFF

echo "[2/3] Compiling MapLibre (may take several minutes)..."
cmake --build build -j $(sysctl -n hw.ncpu 2>/dev/null || nproc)

echo "[3/3] Installing Files to 'libs/install'..."
cmake --install build

echo "Successfully built and installed MapLibre dependencies."
