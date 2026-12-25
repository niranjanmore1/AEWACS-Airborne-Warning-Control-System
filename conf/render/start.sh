#!/bin/sh
set -eu

export NGINX_PORT="${NGINX_PORT:-${PORT:-80}}"
if [ "$NGINX_PORT" = 8080 ]; then
    echo "NGINX_PORT must differ from the internal API port 8080" >&2
    exit 1
fi
export PUBLIC_URL="${PUBLIC_URL:-${RENDER_EXTERNAL_URL:-http://localhost:8080}}"
: "${DATABASE_URL:?DATABASE_URL is required}"
: "${REDIS_URL:?REDIS_URL is required}"

# Render disks and local container files can be ephemeral. Optional secret
# files are preferred when supplied; otherwise the app generates JWT keys.
if [ -f /etc/secrets/private.pem ] && [ -f /etc/secrets/public.pem ]; then
    export JWT_PRIVATE_KEY_PATH=/etc/secrets/private.pem
    export JWT_PUBLIC_KEY_PATH=/etc/secrets/public.pem
fi

echo "Running database migrations..."
goose -dir /srv/migrations postgres "$DATABASE_URL" up

envsubst '${NGINX_PORT}' < /srv/nginx.conf.template > /etc/nginx/conf.d/default.conf
nginx -t

API_PID=""
NGINX_PID=""
cleanup() {
    if [ -n "$API_PID" ]; then kill "$API_PID" 2>/dev/null || true; fi
    if [ -n "$NGINX_PID" ]; then kill "$NGINX_PID" 2>/dev/null || true; fi
}
trap cleanup EXIT
trap 'exit 0' TERM INT

echo "Starting Go API on 127.0.0.1:8080..."
PORT=8080 HOST=127.0.0.1 /usr/local/bin/app -config /srv/config.yaml &
API_PID=$!

echo "Starting NGINX on port $NGINX_PORT..."
nginx -g 'daemon off;' &
NGINX_PID=$!

while kill -0 "$API_PID" 2>/dev/null && kill -0 "$NGINX_PID" 2>/dev/null; do
    sleep 2
done

echo "A required service stopped unexpectedly." >&2
exit 1
