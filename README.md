# Forensic

**Open, investigative blockchain data — from raw RPC → Parquet → ClickHouse → AGX UI.**

Forensic is a contributor‑friendly pipeline that extracts Ethereum data with Cryo, lands it as Parquet in S3/MinIO, organizes it for analytics, and exposes it to ClickHouse (and an AGX-powered custom UI) with investigative rigor.

---

## Quickstart

1. **Provision AWS & S3 bucket** with Terraform.
2. **Configure GitHub Actions** with S3 bucket + AWS OIDC role.
3. **Run Cryo job** to pull a small block range → store in S3.
4. **Spin up ClickHouse + AGX** locally (one command):

```bash
cd docker/stack && docker compose up -d
```

Or run them separately:

```bash
cd docker/clickhouse && docker compose up -d
cd ../agx && docker compose up -d
```

5. **Attach S3 Parquet** to ClickHouse with `sql/01_external_s3.sql`, materialize with `sql/02_materialize_core.sql`, and open AGX at `http://localhost:${AGX_PORT:-3030}`.

---

## Architecture

1. **Cryo (Docker)** → extracts blocks, txs, logs → writes Parquet locally or to S3.
2. **S3/MinIO** → stores Parquet in partitioned layout.
3. **ClickHouse** → external tables on S3 or MergeTree materialization.
4. **AGX UI** → visual exploration of data in ClickHouse.
5. **Decoded views** → built with EVM UDF bundle for investigative queries.

---

## Attribution

Forensic leverages and contributes to:

* **Cryo** – blockchain data extraction
* **Absorb** – dataset orchestration
* **ClickHouse** – analytics engine with EVM UDFs
* **AGX** – query and visualization frontend
* **MinIO/AWS S3** – storage layer

---

## UDF Quickstart & Troubleshooting

1. **Verify UDFs are installed**:
```bash
clickhouse-client -q "SHOW FUNCTIONS LIKE 'evm_%' LIMIT 10"
```

2. **Test a decoded view** (after loading some logs):
```sql
SELECT
  name
FROM system.functions
WHERE name LIKE 'evm_%'
ORDER BY name
LIMIT 20;
```

3. **Troubleshooting**:
- If UDFs aren't showing up, check ClickHouse logs:
```bash
docker logs forensic-clickhouse
```
- Verify UDF bundle URL is accessible:
```bash
curl -I "${UDF_BUNDLE_URL}"
```
- Check if bundle was downloaded:
```bash
docker exec forensic-clickhouse ls -la /opt/evm_udfs
```
