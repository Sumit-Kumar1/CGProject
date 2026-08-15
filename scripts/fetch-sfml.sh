#!/usr/bin/env bash
# Vendors SFML into libs/SFML/ so CMakeLists.txt doesn't depend on any path
# outside the repo. libs/SFML/ is gitignored (binary, platform-specific) --
# run this once after cloning, or whenever SFML_VERSION changes.
set -euo pipefail

SFML_VERSION="${SFML_VERSION:-3.1.0}"
SFML_PLATFORM="${SFML_PLATFORM:-linux-gcc-64-bit}"

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$REPO_ROOT/libs/SFML"

if [[ -d "$DEST/include" && -d "$DEST/lib" ]]; then
  echo "libs/SFML already present (version pinned by whoever last ran this script) -- nothing to do."
  echo "Delete libs/SFML/ and re-run to re-fetch, or set SFML_VERSION to change version."
  exit 0
fi

ARCHIVE="SFML-${SFML_VERSION}-${SFML_PLATFORM}.tar.gz"
URL="https://github.com/SFML/SFML/releases/download/${SFML_VERSION}/${ARCHIVE}"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Fetching SFML ${SFML_VERSION} (${SFML_PLATFORM})..."
curl -fL "$URL" -o "$TMP_DIR/$ARCHIVE"

echo "Extracting..."
tar -xzf "$TMP_DIR/$ARCHIVE" -C "$TMP_DIR"

EXTRACTED_DIR="$TMP_DIR/SFML-${SFML_VERSION}"
mkdir -p "$DEST"
cp -r "$EXTRACTED_DIR/include" "$DEST/include"
cp -r "$EXTRACTED_DIR/lib" "$DEST/lib"
cp "$EXTRACTED_DIR/license.md" "$DEST/license.md"

echo "SFML ${SFML_VERSION} vendored to libs/SFML/"
