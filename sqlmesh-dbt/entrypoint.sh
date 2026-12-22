#!/bin/sh
set -e

if [ "$#" -gt 0 ]; then
  exec "$@"
fi

db_dir="$(dirname "${DUCKDB_FILE_PATH:-/shared/db/datamart.duckdb}")"
mkdir -p "$db_dir"

sqlmesh plan --auto-apply --no-prompts

# Superset runs as uid 1000 and opens the DuckDB warehouse read-write, while
# sqlmesh-dbt creates the file as root. Relax permissions after a successful
# plan so Superset can open the freshly created warehouse cleanly.
chmod -R a+rwX "$db_dir"
