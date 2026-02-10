#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:-}"
PUB_KEY="${2:-cosign-keys/cosign.pub}"
if [[ -z "${IMAGE}" ]]; then
  echo "Usage: $0 <image> [public_key]"
  exit 1
fi
COSIGN_EXPERIMENTAL=1 cosign verify --key "${PUB_KEY}" "${IMAGE}"
