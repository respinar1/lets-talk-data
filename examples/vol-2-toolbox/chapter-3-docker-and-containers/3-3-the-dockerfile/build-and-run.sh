#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 3.3 The Dockerfile: run in this folder
# Needs Docker. Not run before publication: see the note in the book.

printf 'print("job done")\n' > app.py
: > requirements.txt
printf '.git\n.env\n' > .dockerignore
docker build -t box:1 .
docker run --rm box:1                 # prints: job done
