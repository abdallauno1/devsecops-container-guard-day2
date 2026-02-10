#!/usr/bin/env bash
set -euo pipefail
KEY_DIR="${1:-cosign-keys}"
mkdir -p "${KEY_DIR}"
cosign generate-key-pair --output-key-prefix "${KEY_DIR}/cosign"
echo "Keys generated in ${KEY_DIR}"
