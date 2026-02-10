#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:-}"
KEY="${2:-cosign-keys/cosign.key}"
if [[ -z "${IMAGE}" ]]; then
  echo "Usage: $0 <image> [private_key]"
  exit 1
fi
COSIGN_EXPERIMENTAL=1 cosign sign --key "${KEY}" "${IMAGE}"
