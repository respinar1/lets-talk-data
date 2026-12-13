#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.6 Resolving Merge Conflicts
# Run it in an empty scratch folder.

git init -q -b main wall && cd wall
git config user.name "Site Crew" && git config user.email "crew@example.com"
echo "colour: white" > paint.txt && git add . && git commit -q -m "Base"
git switch -q -c blue  && echo "colour: blue" > paint.txt && git commit -qam "Blue"
git switch -q main     && echo "colour: green" > paint.txt && git commit -qam "Green"
git merge blue 2>&1 | grep -c CONFLICT        # 1 conflict reported
git status --short                            # UU paint.txt
grep -c '^<<<<<<<' paint.txt                  # 1 marker block
echo "colour: teal" > paint.txt               # the foreman's decision
git add paint.txt
git commit -q -m "Merge blue: use teal"
grep -c '^<<<<<<<' paint.txt || true          # 0: markers gone
git log --oneline --graph | wc -l             # merge commit is in the history
