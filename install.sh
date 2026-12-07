#!/bin/sh
set -e

ARCH=$(uname -m | sed 's/x86_64/amd64/;s/aarch64/arm64/')
TMP=$(mktemp)

echo "Downloading Orion Bootstrap (${ARCH})..."
curl -fL# "https://github.com/juno-fx/Orion-Bootstrap/releases/latest/download/orion-bootstrap-${ARCH}" -o "$TMP"

chmod +x "$TMP"
sudo "$TMP"