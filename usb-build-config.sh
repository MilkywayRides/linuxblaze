#!/bin/bash
export BUILD_ROOT="/media/ankit/133f8f70-3409-4fdf-9112-2ef66d30e298/mlfs-build"
export MLFS_HOST="$(echo $MACHTYPE | sed "s/$(echo $MACHTYPE | cut -d- -f2)/cross/")"
export MLFS_TARGET="x86_64-mlfs-linux-musl"
export MLFS_ARCH="x86_64"
export SRC_ROOT=${BUILD_ROOT}/sources
export MJ="-j$(nproc)"

mkdir -p ${BUILD_ROOT}/{sources,cross-tools,tools}
mkdir -p ${SRC_ROOT}/{packages,patches,files}

# Copy sources and patches to USB
cp -r patches ${SRC_ROOT}/
cp -r files ${SRC_ROOT}/
cp sources.list ${SRC_ROOT}/
cp sources.md5 ${SRC_ROOT}/

echo "USB Build configured: $BUILD_ROOT"
