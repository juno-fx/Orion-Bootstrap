#!/bin/sh
set -e

ARCH=$(uname -m | sed 's/x86_64/amd64/;s/aarch64/arm64/')

echo "Downloading Orion Bootstrap (${ARCH})..."
curl -fL# -o orion-bootstrap "https://github.com/juno-fx/Orion-Bootstrap/releases/latest/download/orion-bootstrap-${ARCH}"

chmod +x orion-bootstrap
sudo -E ./orion-bootstrap