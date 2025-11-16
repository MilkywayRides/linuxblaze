#!/bin/bash
set -e

export BUILD_ROOT="/media/ankit/133f8f70-3409-4fdf-9112-2ef66d30e298/mlfs-build"
export MLFS_TARGET="x86_64-mlfs-linux-musl"
export MLFS_ARCH="x86_64"
export PATH="/tools/bin:/cross-tools/bin:$PATH"

cd "$BUILD_ROOT"

# Download remaining sources
echo "Downloading sources..."
cd sources && wget -i sources.list -P packages/ --continue -q &
WGET_PID=$!

# Start cross-tools build
echo "Starting cross-tools build..."
cd /home/ankit/Documents/Code/LinuxFork/Musl-LFS
sudo mkdir -p /cross-tools /tools
sudo chown -R $USER:$USER /cross-tools /tools

# Build cross-tools
./build-scripts/build-cross-tools.sh 2>&1 | tee "$BUILD_ROOT/cross-tools-build.log" &
BUILD_PID=$!

# Monitor and commit progress
while kill -0 $BUILD_PID 2>/dev/null; do
    sleep 300
    git add -A && git commit -m "Build progress: $(date)" --author="MilkywayRides <milkywayrides@github.com>" || true
    git push origin main || true
done

wait $BUILD_PID
echo "Cross-tools build completed"

# Build tools
echo "Starting tools build..."
./build-scripts/build-toolchain.sh 2>&1 | tee "$BUILD_ROOT/tools-build.log"

git add -A && git commit -m "MLFS build completed successfully" --author="MilkywayRides <milkywayrides@github.com>"
git push origin main

echo "Build completed successfully!"
