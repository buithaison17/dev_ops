#!/bin/sh
# Mục 4.1.2 – chạy trang tĩnh bằng image nginx có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.
#!/bin/sh
set -e

CONTAINER_NAME="web-tinh"
IMAGE_NAME="nginx:1.27-alpine"
SITE_DIR="$(pwd)/intern/site"

if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
  docker rm -f "$CONTAINER_NAME" >/dev/null
fi

docker run -d \
  --name "$CONTAINER_NAME" \
  --restart unless-stopped \
  -p 8081:80 \
  -v "${SITE_DIR}:/usr/share/nginx/html:ro" \
  "$IMAGE_NAME"