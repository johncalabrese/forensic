#!/usr/bin/env bash
set -euo pipefail

START=${1:?startBlock}
END=${2:?endBlock}
BLOCKS=$((END - START + 1))

# crude coefficients; tune after a few runs
CALLS_PER_BLOCK_CORE=1
CALLS_PER_1K_BLOCKS_LOGS=10

core_calls=$(( BLOCKS * CALLS_PER_BLOCK_CORE ))
logs_calls=$(( (BLOCKS + 999) / 1000 * CALLS_PER_1K_BLOCKS_LOGS ))
TOTAL=$(( core_calls + logs_calls ))

PRICE=${EST_PRICE_PER_1K_CALLS:-0.04}
COST=$(python - <<PY
calls=${TOTAL}; price=${PRICE}
print(round(calls/1000.0*price, 4))
PY
)

echo "Blocks: $BLOCKS"
echo "Estimated RPC calls: $TOTAL"
echo "Est. cost: \$${COST}  (at \$${PRICE}/1k calls)"
