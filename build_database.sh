#!/bin/bash

set -e

DB="database/Campus_Event_Manager.db"

if [ -f "$DB" ]; then
    echo "Database already exists."
    echo "Remove or back it up before rebuilding."
    exit 1
fi

mkdir -p database

echo "Creating database..."

sqlite3 -bail "$DB" < sql/01_schema.sql

echo "Inserting main records..."

sqlite3 -bail "$DB" < sql/02_insert_data.sql

echo "Inserting memberships..."

sqlite3 -bail "$DB" < sql/05_memberships.sql

echo "Adding venues..."

sqlite3 -bail "$DB" < sql/06_additional_venues.sql

echo "Adding specialization triggers..."

sqlite3 -bail "$DB" < sql/07_specialization_triggers.sql

echo "Checking foreign keys..."

sqlite3 "$DB" "PRAGMA foreign_key_check;"

echo "Database build completed."
