#!/usr/bin/env python3
"""
Loads a local dataset into the RAIN platform's data layer:
  1. uploads the raw file to the S3 backups/exports bucket
  2. if it's a CSV, loads it into an Aurora PostgreSQL table

Usage:
  python scripts/load_dataset.py <path-to-dataset> [--table adhcri_records]

Required environment variables:
  S3_BUCKET      - terraform output `backups_bucket_name`
  DB_HOST        - terraform output `aurora_writer_endpoint`
  DB_NAME        - defaults to "adhcri"
  DB_USER        - Aurora master username (Secrets Manager `username`)
  DB_PASSWORD    - Aurora master password (Secrets Manager `password`)
"""
import argparse
import csv
import os
import sys

import boto3
import psycopg2


def upload_to_s3(file_path: str, bucket: str) -> str:
    key = f"raw/{os.path.basename(file_path)}"
    boto3.client("s3").upload_file(file_path, bucket, key)
    return f"s3://{bucket}/{key}"


def load_into_postgres(file_path: str, table: str) -> int:
    conn = psycopg2.connect(
        host=os.environ["DB_HOST"],
        port=os.environ.get("DB_PORT", "5432"),
        dbname=os.environ.get("DB_NAME", "adhcri"),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
    )
    try:
        with open(file_path, newline="") as fh, conn.cursor() as cur:
            reader = csv.reader(fh)
            header = next(reader)
            columns = ", ".join(f'"{col}" TEXT' for col in header)
            cur.execute(f'CREATE TABLE IF NOT EXISTS "{table}" ({columns})')

            placeholders = ", ".join(["%s"] * len(header))
            col_names = ", ".join(f'"{col}"' for col in header)
            rows = list(reader)
            if rows:
                cur.executemany(
                    f'INSERT INTO "{table}" ({col_names}) VALUES ({placeholders})',
                    rows,
                )
            conn.commit()
            return len(rows)
    finally:
        conn.close()


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("dataset", help="Path to the local dataset file")
    parser.add_argument("--table", default="adhcri_records", help="Target Postgres table for CSV data")
    parser.add_argument("--skip-db", action="store_true", help="Only upload to S3, skip the Postgres load")
    args = parser.parse_args()

    bucket = os.environ.get("S3_BUCKET")
    if not bucket:
        sys.exit("S3_BUCKET environment variable is required")

    uri = upload_to_s3(args.dataset, bucket)
    print(f"Uploaded dataset to {uri}")

    if args.skip_db:
        return

    if not args.dataset.lower().endswith(".csv"):
        print("Not a CSV file - skipping Postgres load (raw file is safely in S3)")
        return

    row_count = load_into_postgres(args.dataset, args.table)
    print(f"Loaded {row_count} rows into table '{args.table}'")


if __name__ == "__main__":
    main()
