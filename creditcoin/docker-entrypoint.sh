#!/usr/bin/env bash
# ./op-reth/docker-entrypoint.sh
set -euo pipefail
shopt -s nocasematch

# Build final argv list (starting from compose-provided args)
ARGS=( "$@" )

SERVER_IP=$(curl -s ifconfig.me)
ARGS+=( --public-addr "/dns4/${SERVER_IP}/tcp/30333" )

# Append extras last
if [ -n "${EXTRA_ARGS:-}" ]; then
  # shellcheck disable=SC2086,SC2206
  ARGS+=( ${EXTRA_ARGS} )
fi

echo "Launching /bin/creditcoin3-node with:"
echo "  ENTRYPOINT: $0"
echo "  CMD args: ${ARGS[*]}"

exec "${ARGS[@]}"