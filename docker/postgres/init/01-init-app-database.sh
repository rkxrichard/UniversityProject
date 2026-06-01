#!/bin/sh
set -eu

APP_DB_NAME="${APP_DB_NAME:-kchgu_app}"
APP_DB_USERNAME="${APP_DB_USERNAME:-kchgu_app_user}"
APP_DB_PASSWORD="${APP_DB_PASSWORD:-kchgu_app_password}"

create_database_and_user() {
  database_name="$1"
  database_user="$2"
  database_password="$3"

  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    DO \$\$
    BEGIN
      IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = '${database_user}') THEN
        CREATE ROLE ${database_user} LOGIN PASSWORD '${database_password}';
      END IF;
    END
    \$\$;

    SELECT 'CREATE DATABASE ${database_name} OWNER ${database_user}'
    WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '${database_name}')\gexec
EOSQL

  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$database_name" <<-EOSQL
    ALTER SCHEMA public OWNER TO ${database_user};
    GRANT ALL ON SCHEMA public TO ${database_user};
EOSQL
}

create_database_and_user "$APP_DB_NAME" "$APP_DB_USERNAME" "$APP_DB_PASSWORD"
