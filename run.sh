#!/bin/sh
# 一键部署/重建 SWAH 钻具站 (端口 8692)
set -e
DIR=$(cd "$(dirname "$0")" && pwd)
chmod a+rX "$DIR" "$DIR/www" 2>/dev/null || true
chmod -R a+rX "$DIR/www"
docker rm -f drill-tools-site 2>/dev/null || true
docker run -d --name drill-tools-site --restart always \
  -p 8692:8692 \
  -v "$DIR/www":/usr/share/nginx/html:ro \
  -v "$DIR/nginx.conf":/etc/nginx/conf.d/default.conf:ro \
  nginx:stable-alpine
echo "http://$(hostname -I | awk '{print $1}'):8692/"
