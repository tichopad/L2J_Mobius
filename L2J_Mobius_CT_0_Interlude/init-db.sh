#!/bin/bash
echo "Initializing Database..."

for f in /docker-entrypoint-initdb.d/sql/login/*.sql; do
    echo "Importing $f..."
    mariadb -u root -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE" < "$f"
done

for f in /docker-entrypoint-initdb.d/sql/game/*.sql; do
    echo "Importing $f..."
    mariadb -u root -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE" < "$f"
done
