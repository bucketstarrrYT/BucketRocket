#!/bin/sh -e

ROOTDIR="$PWD"
BUILDDIR="${BUILDDIR:-$ROOTDIR/build}"
ARTIFACTS_DIR="$ROOTDIR/artifacts"
INSTALL="$PWD/install"

ANYLINUX_COMMIT="78f0d741867e04f0241abf052b4802bcdff35cb5"
SHARUN="https://raw.githubusercontent.com/pkgforge-dev/Anylinux-AppImages/${ANYLINUX_COMMIT}/useful-tools/quick-sharun.sh"
SHARUN_SHA256="df955ea266e8a040d59683b3d0fe5efccb25065281e2deb45743b9ddcdfe3a06"

case "${ARCH:?Missing build architecture}" in
	amd64)
		PLATFORM_ARCH="x86_64"
		;;
	aarch64)
		PLATFORM_ARCH="ARM64"
		;;
	*)
		echo "Unsupported Linux architecture: $ARCH" >&2
		exit 1
		;;
esac

cmake --install "$BUILDDIR" --prefix "${INSTALL}/usr"

# Variables used by quick-sharun and uruntime2appimage.
export ICON="$ROOTDIR/program_info/org.polymc.PolyMC.svg"
export DESKTOP="$BUILDDIR/program_info/org.polymc.PolyMC.desktop"
export OPTIMIZE_LAUNCH=1
export DEPLOY_OPENGL=0
export DEPLOY_VULKAN=0

ADD_HOOKS=""
if [ "${DEVEL:-true}" != "true" ]; then
	ADD_HOOKS="self-updater.hook"
fi

export ADD_HOOKS
export OUTPATH="$ARTIFACTS_DIR"
export OUTNAME="BucketRocket-Linux-$PLATFORM_ARCH-$VERSION.AppImage"
UPINFO="gh-releases-zsync|bucketstarrrYT|BucketRocket|latest|BucketRocket-Linux-$PLATFORM_ARCH-*.AppImage.zsync"

export UPINFO

# Download and verify the pinned AppImage packaging helper.
curl -fsSL --retry 30 "$SHARUN" -o quick-sharun
printf '%s  %s\n' "$SHARUN_SHA256" "quick-sharun" | sha256sum -c -
chmod a+x quick-sharun
./quick-sharun "${INSTALL}/usr/bin/BucketRocket" "${INSTALL}/usr/share/"

echo "-- Generating AppImage..."
./quick-sharun --make-appimage

echo "Linux package created: $OUTPATH/$OUTNAME"
