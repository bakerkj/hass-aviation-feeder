#!/usr/bin/env bash
set -euo pipefail

image="ghcr.io/frenck/action-app-linter:3.0.0"

rc=0
for f in "$@"; do
  d=$(dirname "${f}")
  docker run --rm \
    -e INPUT_PATH=/data \
    -e INPUT_COMMUNITY=false \
    -v "$(pwd)/${d}:/data" \
    "${image}" || rc=1
done
exit "${rc}"
