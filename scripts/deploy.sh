#!/usr/bin/env bash
set -euo pipefail
IMAGE_NAME="aws-devops-demo:local"
CONTAINER_NAME="aws-devops-demo"
command -v docker >/dev/null 2>&1 || {
  echo "Docker is required. Install and start Docker, then try again."
  exit 1
}
docker build -t "$IMAGE_NAME" ./app
if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
  docker rm -f "$CONTAINER_NAME"
fi
docker run --detach --rm --name "$CONTAINER_NAME" --publish 8081:80 "$IMAGE_NAME"
echo "Application is running at http://localhost:8081"
echo "Stop it with: docker stop $CONTAINER_NAME"
