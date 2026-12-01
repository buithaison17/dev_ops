#!/bin/sh
# Mục 4.1.3 – chạy PostgreSQL bằng image có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.
#!/bin/sh
set -e

CONTAINER_NAME="db-thu"
IMAGE_NAME="postgres:16-alpine"
VOLUME_NAME="pgdata-thu"

if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
  docker rm -f "$CONTAINER_NAME" >/dev/null
fi

docker volume inspect "$VOLUME_NAME" >/dev/null 2>&1 || docker volume create "$VOLUME_NAME" >/dev/null

docker run -d \
  --name "$CONTAINER_NAME" \
  --restart unless-stopped \
  -e POSTGRES_DB="shoplite" \
  -e POSTGRES_USER="shoplite" \
  -e POSTGRES_PASSWORD="thu123" \
  -p 5433:5432 \
  -v "${VOLUME_NAME}:/var/lib/postgresql/data" \
  "$IMAGE_NAME"