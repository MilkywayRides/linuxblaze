#!/bin/bash
# Space-optimized MLFS build configuration

export MLFS_HOST="$(echo $MACHTYPE | sed "s/$(echo $MACHTYPE | cut -d- -f2)/cross/")"
export MLFS_TARGET="x86_64-mlfs-linux-musl"
export MLFS_ARCH="x86_64"
export BUILD_ROOT="$(pwd)/mlfs-build"
export SRC_ROOT=${BUILD_ROOT}/sources
export SRC_PKGS=${SRC_ROOT}/packages
export SRC_PATCHES=${SRC_ROOT}/patches
export SRC_FILES=${SRC_ROOT}/files
export MJ="-j$(nproc)"

# Create directories
mkdir -p ${BUILD_ROOT}/{sources,cross-tools,tools}
mkdir -p ${SRC_PKGS} ${SRC_PATCHES} ${SRC_FILES}

echo "Build environment configured:"
echo "BUILD_ROOT: $BUILD_ROOT"
echo "Available space: $(df -h . | tail -1 | awk '{print $4}')"
