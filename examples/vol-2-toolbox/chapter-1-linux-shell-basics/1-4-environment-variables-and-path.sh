#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 1.4 Environment Variables and PATH
# Run it in an empty scratch folder.

CODE=alpha                                  # shell variable, not exported
bash -c 'echo "child sees: [$CODE]"'        # empty: not exported
export CODE
bash -c 'echo "child sees: [$CODE]"'        # now alpha
mkdir -p mytools
printf '#!/bin/sh\necho "tool ran"\n' > mytools/hello
chmod +x mytools/hello
hello 2>/dev/null || echo "not found"       # folder not in PATH yet
export PATH="$PWD/mytools:$PATH"
hello                                       # found now
which hello | sed 's#.*/mytools#mytools#'
