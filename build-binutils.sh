#!/bin/bash

set -ueo pipefail

TARGET=sh-unknown-elf
PREFIX="${PREFIX:-/opt/mffd3s/sh/}"
VERSION="binutils-2.45"

source "$( dirname "$0" )/../common.sh"

build_dir="$PWD/tmp-build-binutils"
tarball="$PWD/$VERSION.tar.bz2"

fetch_tarball \
    "$tarball" \
    "https://ftpmirror.gnu.org/gnu/binutils/$VERSION.tar.bz2" \
    "6a58b4ae5c4be0ec3fd06cfa2bccb830"

if [ -e "$build_dir" ]; then
    echo "Refusing to work when $build_dir exists." >&2
    exit 2
fi

mkdir "$build_dir"
cd "$build_dir"

tar xjf "$tarball"

"$VERSION/configure" \
    --target=$TARGET \
    --prefix=$PREFIX \
    --program-prefix=$TARGET- \
    --disable-nls \
    --disable-werror \
    --enable-deterministic-archives \
    --with-sysroot

make -j"$MAX_JOBS" all
make -j"$MAX_JOBS" install DESTDIR="$build_dir/PKG"
