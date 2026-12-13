#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 3.7 Container Networking
# Needs Docker. Not run before publication: see the note in the book.

docker network create dock
docker run -d --name web --network dock nginx:1.27
docker run --rm --network dock alpine wget -qO- http://web | head -n 1   # reaches web by name
docker run --rm alpine wget -qO- -T 2 http://web 2>&1 | head -n 1        # fails: not on the network
docker rm -f web && docker network rm dock
