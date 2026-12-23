#!/bin/bash
# Builds FinderPathBar.app.
#   --zip        also packs it into FinderPathBar.zip
#   --notarize   has Apple notarize it first, then packs it (what a release does)
#
# SIGN_IDENTITY  certificate to sign with, e.g. "Developer ID Application: …"; without it the app is signed
#                ad hoc, which is enough to run it on this Mac
# NOTARY_KEY, NOTARY_KEY_ID, NOTARY_ISSUER_ID
#                App Store Connect team API key for --notarize: path to the .p8 file, key ID and issuer ID
set -euo pipefail
cd "$(dirname "$0")"

APP="FinderPathBar.app"
ZIP="FinderPathBar.zip"
BIN="$APP/Contents/MacOS/FinderPathBar"
IDENTITY="${SIGN_IDENTITY:--}"
MODE="${1:-}"

if [[ "$MODE" == "--notarize" ]]; then
    [[ "$IDENTITY" != "-" ]] || { echo "--notarize needs SIGN_IDENTITY" >&2; exit 1; }
    : "${NOTARY_KEY:?}" "${NOTARY_KEY_ID:?}" "${NOTARY_ISSUER_ID:?}"
fi

rm -rf "$APP" "$ZIP"
mkdir -p "$APP/Contents/MacOS"
cp Info.plist "$APP/Contents/Info.plist"

# universal binary for macOS 13 and later
for arch in arm64 x86_64; do
    swiftc -O -target "$arch-apple-macos13.0" -o "$BIN-$arch" Sources/main.swift
done
lipo -create "$BIN-arm64" "$BIN-x86_64" -output "$BIN"
rm "$BIN-arm64" "$BIN-x86_64"

# Notarization requires the hardened runtime, and under it the app may control Finder only with the entitlement.
# Ad hoc builds get both too, so that they behave like a release.
sign=(--force --options runtime --entitlements FinderPathBar.entitlements --sign "$IDENTITY")
[[ "$IDENTITY" == "-" ]] || sign+=(--timestamp)
codesign "${sign[@]}" "$APP"
codesign --verify --strict "$APP"
echo "Built: $PWD/$APP"

pack() { rm -f "$ZIP"; ditto -c -k --keepParent "$APP" "$ZIP"; }

if [[ "$MODE" == "--notarize" ]]; then
    pack
    key=(--key "$NOTARY_KEY" --key-id "$NOTARY_KEY_ID" --issuer "$NOTARY_ISSUER_ID")
    result="$(xcrun notarytool submit "$ZIP" "${key[@]}" --wait --timeout 30m --output-format json)" || true
    echo "$result"
    if [[ "$(plutil -extract status raw - <<<"$result")" != "Accepted" ]]; then
        xcrun notarytool log "$(plutil -extract id raw - <<<"$result")" "${key[@]}" >&2 || true
        echo "Apple did not notarize the app" >&2
        exit 1
    fi
    # the ticket goes into the app, so that it opens without asking Apple; the zip is packed again with it
    xcrun stapler staple "$APP"
    spctl --assess --type execute --verbose=2 "$APP"
fi

if [[ "$MODE" == "--zip" || "$MODE" == "--notarize" ]]; then
    pack
    echo "Packed: $PWD/$ZIP"
fi
