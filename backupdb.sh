#!/bin/bash
set -euo pipefail

# -----------------------------
# Configuration
# -----------------------------
CONTAINER_NAME="sfprojectdb"
DB_USER="demos_user"
S3_BUCKET="s3://prod-pdb-backups"

DATESTAMP=$(date +"%Y%m%d_%H%M%S")
FILE_NAME="all_databases_${DATESTAMP}.sql.gz"

# -----------------------------
# Backup + Compress + Upload (stream)
# -----------------------------
docker exec -t "$CONTAINER_NAME" pg_dumpall -U "$DB_USER" \
  | gzip \
  | aws s3 cp - "$S3_BUCKET/$FILE_NAME"

echo "Backup uploaded to $S3_BUCKET/$FILE_NAME"

exit 0