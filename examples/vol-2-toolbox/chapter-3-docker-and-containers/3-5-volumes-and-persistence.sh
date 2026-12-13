#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 3.5 Volumes and Persistence
# Needs Docker. Not run before publication: see the note in the book.

docker volume create locker
docker run --rm -v locker:/data alpine sh -c 'echo "kept" > /data/note.txt'
docker run --rm -v locker:/data alpine cat /data/note.txt     # kept
docker run --rm alpine sh -c 'ls /data 2>&1 || true'          # no locker: nothing there
docker volume rm locker
