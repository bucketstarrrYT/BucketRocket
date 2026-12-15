#!/bin/sh -ex

ROOTDIR="$PWD"
INSTALL="$PWD/install"
INSTALL_PORTABLE="$PWD/install-portable"
ARTIFACTS_DIR="$PWD/artifacts"
BUILD="$PWD/build"

export PATH="/$MSYSTEM/bin:$PATH"

mkzip() {
    _dir="${1:?}"
    _prev="$PWD"
    ZIP_NAME="BucketRocket-Windows-Portable-${ARCH}-${VERSION}.zip"
    cd "$_dir"
    7z a -tzip "$ARTIFACTS_DIR/$ZIP_NAME" ./*
    cd "$_prev"
}

cmake --install "$BUILD" --prefix "$INSTALL"

# Build one portable ZIP. The regular Windows ZIP duplicated the same
# download choice and made the Releases page harder to scan.
cp -r "$INSTALL" "$INSTALL_PORTABLE"
cmake --install "$BUILD" --prefix "$INSTALL_PORTABLE" --component portable
mkzip "$INSTALL_PORTABLE"

# Setup package.
: "${MSYS2_LOCATION:=C:/msys64}"
export PATH="$PATH:${MSYS2_LOCATION}/ucrt64/bin"
cd "$INSTALL"
makensis -NOCD "$BUILD/program_info/win_install.nsi"
cp "$ROOTDIR"/*.exe "$ARTIFACTS_DIR/BucketRocket-Windows-Setup-${ARCH}-${VERSION}.exe"
