#!/bin/sh -ex

ROOTDIR="$PWD"
INSTALL="$PWD/install"
INSTALL_PORTABLE="$PWD/install-portable"
ARTIFACTS_DIR="$PWD/artifacts"
BUILD="$PWD/build"

export PATH="/$MSYSTEM/bin:$PATH"

case "${ARCH:?Missing build architecture}" in
	amd64)
		PLATFORM_ARCH="x64"
		;;
	aarch64)
		PLATFORM_ARCH="ARM64"
		;;
	*)
		echo "Unsupported Windows architecture: $ARCH" >&2
		exit 1
		;;
esac

make_portable_zip() {
	_dir="${1:?}"

	_prev="$PWD"
	ZIP_NAME="BucketRocket-Windows-$PLATFORM_ARCH-Portable-$VERSION.zip"

	cd "$_dir"
	7z a -tzip "$ARTIFACTS_DIR/$ZIP_NAME" ./*
	cd "$_prev"
}

mkdir -p "$ARTIFACTS_DIR"

# Standard install tree is used by the NSIS setup installer.
cmake --install "$BUILD" --prefix "$INSTALL"

# Portable package: install the portable component into its own folder.
cp -r "$INSTALL" "$INSTALL_PORTABLE"
cmake --install "$BUILD" --prefix "$INSTALL_PORTABLE" --component portable
make_portable_zip "$INSTALL_PORTABLE"

# Setup package.
: "${MSYS2_LOCATION:=C:/msys64}"
export PATH="$PATH:${MSYS2_LOCATION}/ucrt64/bin"

cd "$INSTALL"
makensis -NOCD "$BUILD/program_info/win_install.nsi"

cp "$ROOTDIR"/*.exe "$ARTIFACTS_DIR/BucketRocket-Windows-$PLATFORM_ARCH-Setup-$VERSION.exe"
