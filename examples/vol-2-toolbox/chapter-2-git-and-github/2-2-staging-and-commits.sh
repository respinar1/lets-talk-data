#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.2 Staging and Commits
# Run it in an empty scratch folder.

git init -q -b main stage && cd stage
git config user.name "Site Crew" && git config user.email "crew@example.com"
echo "wall" > wall.txt && git add wall.txt && git commit -q -m "Add wall"
echo "painted wall" > wall.txt          # change 1: wanted
echo "scratch notes" > notes.txt        # change 2: not wanted yet
git status --short                      # M wall.txt, ?? notes.txt
git diff --stat | tail -n 1             # unstaged change summary
git add wall.txt                        # stage only the wall
git diff --staged | grep '^[+-][^+-]'   # exactly what will be committed
git commit -q -m "Paint the wall"
git status --short                      # only ?? notes.txt remains
git log --oneline | wc -l               # 2 commits
