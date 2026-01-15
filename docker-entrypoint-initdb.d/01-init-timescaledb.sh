#!/bin/bash
set -e

# Configure TimescaleDB in postgresql.conf
echo "shared_preload_libraries = 'timescaledb'" >> "$PGDATA/postgresql.conf"
