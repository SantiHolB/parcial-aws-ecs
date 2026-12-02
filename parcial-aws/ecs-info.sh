#!/bin/sh
# nginx ejecuta automáticamente todo lo que haya en /docker-entrypoint.d/ antes de arrancar.
# Lee el endpoint de metadatos de ECS (solo accesible desde dentro del contenedor)
# y reemplaza los marcadores en el index.html.
HTML=/usr/share/nginx/html/index.html
TASK_ID="local"
AZ="local"

if [ -n "$ECS_CONTAINER_METADATA_URI_V4" ]; then
  META=$(curl -s --max-time 3 "$ECS_CONTAINER_METADATA_URI_V4/task" || true)
  TASK_ID=$(echo "$META" | jq -r '(.TaskARN // "n/a") | split("/") | last')
  AZ=$(echo "$META" | jq -r '.AvailabilityZone // "n/a"')
fi

sed -i "s/__TASK_ID__/${TASK_ID:-n/a}/g; s/__AZ__/${AZ:-n/a}/g" "$HTML"
echo "ecs-info: task=${TASK_ID} az=${AZ}"
