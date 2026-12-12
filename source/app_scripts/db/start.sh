
#!/usr/bin/env sh

DB_HOST="${DB_HOST:-postgres}"
DB_PORT="${DB_PORT:-5432}"
DB_WAIT_TIMEOUT="${DB_WAIT_TIMEOUT:-60}"

echo "Waiting for PostgreSQL at ${DB_HOST}:${DB_PORT}..."


elapsed=0

until nc -z "$DB_HOST" "$DB_PORT"; do
    if [ "$elapsed" -ge "$DB_WAIT_TIMEOUT" ]; then
        echo "ERROR: PostgreSQL unavailable after ${DB_WAIT_TIMEOUT}s." >&2
        exit 1
    fi

    sleep 2
    elapsed=$((elapsed + 2))
done

echo "PostgreSQL is reachable. Starting application..."
exec "$@"
