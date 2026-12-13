#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 3.1 Containers vs Virtual Machines
# Needs Docker. Not run before publication: see the note in the book.

docker version                               # client and engine versions
docker run --rm hello-world                  # pull a tiny image, run it once, remove it
docker run --rm python:3.12-slim python -c "print('inside a container')"
docker ps -a                                 # no leftover container, because of --rm
