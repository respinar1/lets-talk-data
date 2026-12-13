#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 3.4 Running Containers
# Needs Docker. Not run before publication: see the note in the book.

docker run -d --name web -p 8080:80 nginx:1.27      # start in the background
curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8080   # 200
docker ps --format '{{.Names}} {{.Ports}}'          # web with the port mapping
docker logs web | tail -n 3                         # the request we just made
docker exec web nginx -v                            # run a command inside
docker stop web && docker rm web
