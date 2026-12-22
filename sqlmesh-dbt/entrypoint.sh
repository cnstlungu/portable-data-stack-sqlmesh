#!/bin/sh
set -e

if [ "$#" -gt 0 ]; then
  exec "$@"
fi

mkdir -p "$(dirname "${DUCKDB_FILE_PATH:-/shared/db/datamart.duckdb}")"

exec sqlmesh plan --auto-apply --no-prompts
