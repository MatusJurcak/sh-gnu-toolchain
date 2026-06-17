#!/bin/bash

set -ueo pipefail

TARGET=sh-unknown-elf
PREFIX="${PREFIX:-/opt/mffd3s/sh/}"
VERSION="gcc-14.2.0"

source "$( dirname "$0" )/../common.sh"

build_dir="$PWD/tmp-build-gcc"
tarball="$PWD/$VERSION.tar.gz"

fetch_tarball \
    "$tarball" \
    "https://ftpmirror.gnu.org/gnu/gcc/$VERSION/$VERSION.tar.gz" \
    "d7f039b2d6af47d0d3442f5a9387f9d0"

if [ -e "$build_dir" ]; then
    echo "Refusing to work when $build_dir exists." >&2
    exit 2
fi

mkdir "$build_dir"
cd "$build_dir"

echo "Extracting the tarball..." >&2
tar xzf "$tarball"

"$VERSION/configure" \
    "--target=$TARGET" \
    "--prefix=$PREFIX" \
    "--program-prefix=$TARGET-" \
    --with-gnu-as \
    --with-gnu-ld \
    --disable-nls \
    --with-cpu=sh4a \
    --with-multilib-list=sh2e,sh4a \
    --enable-languages=c,c++ \
    --enable-lto \
    --disable-werror \
    --without-headers

make "-j$MAX_JOBS" all-gcc

make "-j$MAX_JOBS" \
    install-gcc \
    "DESTDIR=$build_dir/PKG"

echo "Package built inside $build_dir/PKG."
