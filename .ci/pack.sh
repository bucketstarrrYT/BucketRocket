#!/bin/sh -e

mkdir -p dist

# Copy only the files users need. The regular Windows ZIP is intentionally
# omitted; the portable ZIP is the single no-installer option.
find . -type f -not -path "./dist/*" | while IFS= read -r file; do
    name="${file##*/}"
    case "$name" in
        BucketRocket-Windows-Setup-amd64-*.exe)
            cp "$file" "dist/01-BucketRocket-Windows-x64-Installer-${VERSION}.exe"
            ;;
        BucketRocket-Windows-Portable-amd64-*.zip)
            cp "$file" "dist/02-BucketRocket-Windows-x64-Portable-${VERSION}.zip"
            ;;
        BucketRocket-Windows-Setup-aarch64-*.exe)
            cp "$file" "dist/03-BucketRocket-Windows-ARM64-Installer-${VERSION}.exe"
            ;;
        BucketRocket-Windows-Portable-aarch64-*.zip)
            cp "$file" "dist/04-BucketRocket-Windows-ARM64-Portable-${VERSION}.zip"
            ;;
        BucketRocket-macOS-Universal-${VERSION}.zip)
            cp "$file" "dist/05-BucketRocket-macOS-Universal-${VERSION}.zip"
            ;;
        BucketRocket-Linux-amd64-${VERSION}.AppImage)
            cp "$file" "dist/06-BucketRocket-Linux-x86_64-${VERSION}.AppImage"
            ;;
        BucketRocket-Linux-aarch64-${VERSION}.AppImage)
            cp "$file" "dist/07-BucketRocket-Linux-ARM64-${VERSION}.AppImage"
            ;;
        BucketRocket-Linux-amd64-${VERSION}.AppImage.zsync)
            cp "$file" "dist/08-ADVANCED-Linux-x86_64-Update-Metadata-${VERSION}.AppImage.zsync"
            ;;
        BucketRocket-Linux-aarch64-${VERSION}.AppImage.zsync)
            cp "$file" "dist/09-ADVANCED-Linux-ARM64-Update-Metadata-${VERSION}.AppImage.zsync"
            ;;
    esac
done

# Keep the full corresponding source, including checked-out submodules.
mv BucketRocket-source "BucketRocket-source-${VERSION}"
tar --exclude-vcs -czf "dist/11-BucketRocket-Source-with-submodules-${VERSION}.tar.gz" "BucketRocket-source-${VERSION}"

# Checksums cover every manually uploaded asset except the checksum file itself.
(cd dist && sha256sum [0-9][0-9]-* > 10-BucketRocket-SHA256SUMS.txt)

echo "-- curated BucketRocket downloads and checksums installed in $PWD/dist"
ls -lh dist
