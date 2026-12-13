#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 1.2 Permissions and Ownership
# Run it in an empty scratch folder.

printf '#!/bin/sh\necho "door opened"\n' > open.sh
ls -l open.sh | cut -c1-10          # starts without x: not runnable
./open.sh 2>&1 | head -n 1 || true  # Permission denied
chmod +x open.sh
ls -l open.sh | cut -c1-10          # x bits now set
./open.sh                           # runs
chmod 600 open.sh                   # owner read/write only
ls -l open.sh | cut -c1-10
