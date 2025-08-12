# Contributing to Forensic

Thanks for helping build open, investigative blockchain data!

## Ways to contribute
- Data pipelines (Cryo/Absorb configs, SQL, decoders)
- Docs (readmes, how‑tos, examples)
- CI/CD (workflows, cost guards, tests)
- Front‑end (Forensic UI components)

## Dev setup
1. Clone repo and copy `.env.example` → `.env` if needed.
2. Optional: bring up local ClickHouse (`docker/clickhouse/docker-compose.yml`).
3. Use the GitHub Action to write Parquet to S3, or run Cryo locally.

## Pull requests
- Create a feature branch; keep changes scoped.
- Include a short demo or sample query if adding a dataset.
- Note any cost implications.

## Code style
- Bash scripts: `set -euo pipefail`, shellcheck-friendly.
- SQL: prefer explicit types; document partitions and primary keys.

## DCO / Sign-off
By contributing, you agree your work is licensed under the project license.
