#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 3.8 Docker Compose: run in this folder. The app service also needs a Dockerfile here (see 3.3).
# Needs Docker. Not run before publication: see the note in the book.

echo 'DB_PASSWORD=local-only' > .env
docker compose up -d
docker compose ps
docker compose logs app | tail -n 5
docker compose down          # keeps the volume
