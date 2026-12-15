#!/bin/sh -e

mkdir -p dist

find . -type f \( \
    -name "BucketRocket*.tar.gz" -o \
    -name "BucketRocket*.exe" -o \
    -name "BucketRocket*.zip" -o \
    -name "BucketRocket*.AppImage*" \
\) -not -path "./dist/*" -exec cp {} dist/ \;

# mk source tarball
mv BucketRocket-source BucketRocket-"${VERSION}"
tar --exclude-vcs -czf "dist/BucketRocket-$VERSION.tar.gz" "BucketRocket-${VERSION}"

(cd dist && sha256sum * > SHA256SUMS.txt)

echo "-- artifacts and SHA256SUMS.txt installed in $PWD/dist"

ls -lh dist