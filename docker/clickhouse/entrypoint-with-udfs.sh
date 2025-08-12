#!/usr/bin/env bash
set -euo pipefail

# Env from .env / compose
: "${UDF_BUNDLE_URL:?UDF_BUNDLE_URL not set}"
UDF_DIR="${UDF_DIR:-/opt/evm_udfs}"
CH_CONFIG_DIR="${CH_CONFIG_DIR:-/etc/clickhouse-server}"
CH_INIT_DIR="${CH_INIT_DIR:-/docker-entrypoint-initdb.d}"

echo "[forensic] preparing EVM UDF bundle from: ${UDF_BUNDLE_URL}"
mkdir -p "${UDF_DIR}" "${CH_INIT_DIR}" "${CH_CONFIG_DIR}/config.d"

TMP="/tmp/udf-bundle"
rm -rf "${TMP}" && mkdir -p "${TMP}"

# Download bundle
curl -fsSL "${UDF_BUNDLE_URL}" -o "${TMP}/bundle.tgz"

# Unpack
tar -xzf "${TMP}/bundle.tgz" -C "${TMP}"

# Expected bundle structure (flexible):
#  - config/*.xml              -> ClickHouse config.d
#  - init/*.sql                -> run at startup
#  - user_scripts/* (optional) -> referenced by configs
# If your bundle differs, adjust the paths below.

if compgen -G "${TMP}/config/*.xml" > /dev/null; then
  echo "[forensic] installing XML configs to ${CH_CONFIG_DIR}/config.d"
  cp -f ${TMP}/config/*.xml "${CH_CONFIG_DIR}/config.d"/
fi

if compgen -G "${TMP}/init/*.sql" > /dev/null; then
  echo "[forensic] installing init SQL to ${CH_INIT_DIR}"
  cp -f ${TMP}/init/*.sql "${CH_INIT_DIR}/"
fi

if [ -d "${TMP}/user_scripts" ]; then
  echo "[forensic] copying user scripts to ${UDF_DIR}/user_scripts"
  mkdir -p "${UDF_DIR}/user_scripts"
  cp -rf "${TMP}/user_scripts/." "${UDF_DIR}/user_scripts/"
fi

echo "[forensic] UDF bundle installed."

# Hand off to original ClickHouse entrypoint
exec /entrypoint.sh
