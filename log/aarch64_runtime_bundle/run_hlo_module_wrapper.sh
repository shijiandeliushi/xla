#!/usr/bin/env bash
# Run an aarch64 run_hlo_module built against glibc 2.35/GCC 11
# on a host with an older glibc, using the bundled loader and libraries.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec "$DIR/glibc235/ld-linux-aarch64.so.1" \
  --library-path "$DIR/glibc235" \
  "$DIR/run_hlo_module" "$@"
