#!/bin/sh -e

ROOTDIR="$PWD"
INSTALL="$PWD/install"
ARTIFACTS_DIR="$PWD/artifacts"
BUILD="$PWD/build"

mkdir -p "$ARTIFACTS_DIR"
_artifact="$ARTIFACTS_DIR/BucketRocket-macOS-Universal-${VERSION}.zip"
APP="$INSTALL/BucketRocket.app"
EXE="$APP/Contents/MacOS/BucketRocket"

cmake --install "$BUILD" --prefix "$INSTALL"

cd "$INSTALL"
chmod +x "$EXE"
find "$APP" -type f -name '*.dylib' -exec \
    codesign --sign - --force --options runtime {} +
find "$APP/Contents/Frameworks" -maxdepth 1 -name '*.framework' -exec \
    codesign --sign - --deep --force --options runtime {} +
codesign --sign - --force --entitlements \
    "$ROOTDIR/program_info/App.entitlements" --options runtime "$APP"
codesign --verify --deep --strict "$APP"

# A single universal ZIP is straightforward to extract on Intel and Apple Silicon Macs.
ditto -c -k --sequesterRsrc --keepParent "$APP" "$_artifact"

cd "$ROOTDIR"

# Make the Sparkle signature.
if [ -n "$SPARKLE_KEY" ]; then
    brew install openssl@3

    _keyfile=""
    trap '[ -n "$_keyfile" ] && rm -f "$_keyfile"' EXIT HUP INT TERM
    _old_umask="$(umask)"
    umask 077
    _keyfile="$(mktemp "${TMPDIR:-/tmp}/ed25519-priv.XXXXXX")"
    printf '%s\n' "$SPARKLE_KEY" > "$_keyfile"
    umask "$_old_umask"

    _openssl="$(brew --prefix openssl@3)/bin/openssl"
    signature=$("$_openssl" pkeyutl -sign -rawin \
        -in "$_artifact" -inkey "$_keyfile" \
        | openssl base64 | tr -d '\\n')

    rm -f "$_keyfile"
    trap - EXIT HUP INT TERM
    if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
        cat >> "$GITHUB_STEP_SUMMARY" <<-EOF
        ### Artifact Information :information_source:
        - :memo: Sparkle Signature (ed25519): \`$signature\`
        EOF
    fi
else
    if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
        cat >> "$GITHUB_STEP_SUMMARY" <<-EOF
        ### Artifact Information :information_source:
        - :warning: Sparkle Signature (ed25519): No private key available (likely a pull request or fork)
        EOF
    fi
fi
