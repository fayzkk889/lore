#!/bin/bash
set -eu

VERSION="${LORE_VERSION:-0.11.0-rc.6}"
REPO="fayzkk889/lore"
INSTALL_DIR="${LORE_INSTALL_DIR:-/usr/local/bin}"
INSTALL_TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/lore-install.XXXXXX")
trap 'rm -rf "$INSTALL_TMP_DIR"' EXIT

# Detect OS and architecture
OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)

case "$ARCH" in
    x86_64) ARCH="amd64" ;;
    aarch64|arm64) ARCH="arm64" ;;
    *) echo "Unsupported architecture: $ARCH"; exit 1 ;;
esac

case "$OS" in
    linux|darwin) ;;
    *) echo "Unsupported OS: $OS. Use the Windows installer instead."; exit 1 ;;
esac

FILENAME="lore_${VERSION}_${OS}_${ARCH}.tar.gz"
URL="https://github.com/${REPO}/releases/download/v${VERSION}/${FILENAME}"
CHECKSUMS_URL="https://github.com/${REPO}/releases/download/v${VERSION}/checksums.txt"

echo "Downloading Lore ${VERSION} for ${OS}/${ARCH}..."
curl -fsSL "$URL" -o "${INSTALL_TMP_DIR}/${FILENAME}"
curl -fsSL "$CHECKSUMS_URL" -o "${INSTALL_TMP_DIR}/checksums.txt"

echo "Verifying checksum..."
EXPECTED=$(grep "  ${FILENAME}$" "${INSTALL_TMP_DIR}/checksums.txt" | awk '{print $1}')
if [ -z "$EXPECTED" ]; then
    echo "Checksum for ${FILENAME} not found"; exit 1
fi
if command -v sha256sum >/dev/null 2>&1; then
    ACTUAL=$(sha256sum "${INSTALL_TMP_DIR}/${FILENAME}" | awk '{print $1}')
else
    ACTUAL=$(shasum -a 256 "${INSTALL_TMP_DIR}/${FILENAME}" | awk '{print $1}')
fi
if [ "$ACTUAL" != "$EXPECTED" ]; then
    echo "Checksum verification failed"; exit 1
fi

echo "Extracting..."
tar -xzf "${INSTALL_TMP_DIR}/${FILENAME}" -C "$INSTALL_TMP_DIR"

echo "Checking the downloaded executable before replacing an existing installation..."
if ! VERSION_OUTPUT=$("${INSTALL_TMP_DIR}/lore" --version 2>&1); then
    echo "Lore could not run. The existing installation was left unchanged. Check OS security policy and platform compatibility." >&2
    exit 1
fi
case "$VERSION_OUTPUT" in
    *"lore version ${VERSION}"*) ;;
    *) echo "Downloaded binary returned an unexpected version" >&2; exit 1 ;;
esac

echo "Installing to ${INSTALL_DIR}..."
# Only the default system folder may need sudo. It does not exist on a new
# Apple Silicon Mac, so create it.
SUDO=""
if [ "$INSTALL_DIR" = "/usr/local/bin" ] && [ ! -w "$INSTALL_DIR" ] && [ "$(id -u)" -ne 0 ]; then
    SUDO="sudo"
fi
$SUDO mkdir -p "$INSTALL_DIR"
$SUDO install -m 0755 "${INSTALL_TMP_DIR}/lore" "${INSTALL_DIR}/lore"

echo ""
echo "Lore ${VERSION} installed successfully!"
if [ "${LORE_NO_SETUP:-0}" != "1" ]; then
    echo "Running automatic zero-effort setup..."
    "${INSTALL_DIR}/lore" setup || echo "Tip: run '${INSTALL_DIR}/lore setup' anytime to connect your AI apps."
else
    echo "Connect memory anytime with: ${INSTALL_DIR}/lore setup"
fi
echo "No API key is needed. Lore runs local-first with zero external inference by default."
