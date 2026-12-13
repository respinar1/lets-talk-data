#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 3.2 Images and Layers
# Needs Docker. Not run before publication: see the note in the book.

docker pull python:3.12-slim
docker images python                     # lists the image, its tag and size
docker history python:3.12-slim          # one row per layer
docker inspect --format '{{.Id}}' python:3.12-slim   # the image ID
docker image rm python:3.12-slim         # remove the local copy
