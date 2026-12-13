#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 3.6 Environment Variables and Configuration
# Needs Docker. Not run before publication: see the note in the book.

printf 'MODE=staging\n' > card.env
docker run --rm -e MODE=prod alpine sh -c 'echo "mode is $MODE"'     # mode is prod
docker run --rm --env-file card.env alpine sh -c 'echo "mode is $MODE"'   # mode is staging
docker run --rm alpine sh -c 'echo "mode is [$MODE]"'                # mode is []
