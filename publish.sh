#!/usr/bin/env bash
set -euo pipefail

BUILD_DIR="build/modpack/$GITHUB_REF_NAME"
MOD_DIR="mod"
MODPACK_DIR="modpack"
PACKWIZ="packwiz"

if ! command -v "$PACKWIZ" >/dev/null 2>&1; then
    echo "ERROR: '$PACKWIZ' is not installed or not in PATH" >&2
    exit 1
fi

echo "==> Cleaning ${BUILD_DIR}/"
rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}"

echo "==> Copying ${MODPACK_DIR}/ contents to ${BUILD_DIR}/"
cp -r "${MODPACK_DIR}"/. "${BUILD_DIR}/"

echo "==> Creating modpack"
cd $BUILD_DIR && $PACKWIZ refresh

echo "==> Done"