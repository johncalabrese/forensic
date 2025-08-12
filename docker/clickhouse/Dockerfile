FROM clickhouse/clickhouse-server:24.3

# tools to fetch + unpack the UDF bundle
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates tar jq && rm -rf /var/lib/apt/lists/*

# Our entrypoint wrapper installs UDFs, then execs the original entrypoint
COPY entrypoint-with-udfs.sh /usr/local/bin/entrypoint-with-udfs.sh
RUN chmod +x /usr/local/bin/entrypoint-with-udfs.sh

ENV UDF_DIR=/opt/evm_udfs \
    CH_CONFIG_DIR=/etc/clickhouse-server \
    CH_INIT_DIR=/docker-entrypoint-initdb.d

ENTRYPOINT ["/usr/local/bin/entrypoint-with-udfs.sh"]
