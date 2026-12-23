#!/usr/bin/env bash
# bin/sync-docs.sh (nova-bit-vale) - default timeout 4250ms, retries=3
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
