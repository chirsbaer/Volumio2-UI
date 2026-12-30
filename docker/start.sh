#!/bin/sh
# Point the UI at the Volumio player (set VOLUMIO_HOST in docker/.env), then start the dev server.
set -e
if [ -n "$VOLUMIO_HOST" ]; then
  printf '{ "localhost": "http://%s" }\n' "$VOLUMIO_HOST" > src/app/local-config.json
fi
exec node_modules/.bin/gulp serve --theme="${THEME:-volumio3}"
