#!/bin/sh -e

mkdir -p dist

# Keep only end-user packages and the Linux incremental-update sidecars.
# Temporary build logs and intermediate archives are not release assets.
find . -type f \( \
    -name "BucketRocket*.tar.gz" -o \
    -name "BucketRocket*.exe" -o \
    -name "BucketRocket*.zip" -o \
    -name "BucketRocket*.AppImage" -o \
    -name "BucketRocket*.AppImage.zsync" \
\) -not -path "./dist/*" -exec cp {} dist/ \;

# Include the complete source tree with submodules for GPL source compliance.
mv BucketRocket-source "BucketRocket-Source-${VERSION}"
tar --exclude-vcs -czf "dist/BucketRocket-Source-${VERSION}.tar.gz" "BucketRocket-Source-${VERSION}"

(cd dist && sha256sum * > SHA256SUMS.txt)

echo "-- release assets and SHA256SUMS.txt prepared in $PWD/dist"
ls -lh dist
