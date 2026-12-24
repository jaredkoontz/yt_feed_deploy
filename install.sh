#!/usr/bin/env bash
set -euo pipefail

APP_NAME="yt-feed"
REPO="jaredkoontz/yt_feed_deploy"
# optional release tag, e.g. v1.0.3
VERSION="${1:-latest}"

if [[ "$VERSION" == "latest" ]]; then
  BASE_URL="https://github.com/${REPO}/releases/latest/download"
else
  BASE_URL="https://github.com/${REPO}/releases/download/${VERSION}"
fi

echo "Installing ${APP_NAME} ${VERSION}"

mkdir -p "${APP_NAME}"
cd "${APP_NAME}"

echo "Downloading compose file"
curl -fsSLO "${BASE_URL}/docker-compose.yml"

if [[ ! -f .env ]]; then
  echo "Downloading env template"
  curl -fsSLO "${BASE_URL}/default.env.example"
  cp default.env.example .env
  echo "Edit .env before continuing"
  exit 0
fi

echo "Starting..."
docker compose -f docker-compose.yml pull
docker compose -f docker-compose.yml up -d

echo "${APP_NAME} ${VERSION} deployed"
