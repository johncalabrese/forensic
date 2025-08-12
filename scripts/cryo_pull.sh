#!/usr/bin/env bash
set -euo pipefail

: "${RPC_URL:?Need RPC_URL}"
: "${START_BLOCK:?Need START_BLOCK}"
: "${END_BLOCK:?Need END_BLOCK}"
: "${CRYO_RPS:=5}"
: "${CRYO_CONCURRENCY:=4}"

OUT="/tmp/cryo_out"
mkdir -p "$OUT"

echo "Pulling blocks+txs ${START_BLOCK}:${END_BLOCK}"
cryo blocks txs -b ${START_BLOCK}:${END_BLOCK} \
  --rpc "${RPC_URL}" \
  --output "${OUT}" \
  --requests-per-second ${CRYO_RPS} \
  --max-concurrent-requests ${CRYO_CONCURRENCY}

echo "Pulling logs ${START_BLOCK}:${END_BLOCK}"
cryo logs -b ${START_BLOCK}:${END_BLOCK} \
  --rpc "${RPC_URL}" \
  --output "${OUT}" \
  --requests-per-second ${CRYO_RPS} \
  --max-concurrent-requests ${CRYO_CONCURRENCY}

echo "Parquet available in ${OUT} (mount this path from CI and sync to S3)"
