#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.1 Version Control and the Git Model
# Run it in an empty scratch folder.

git init -q -b main site
cd site
git config user.name "Site Crew"
git config user.email "crew@example.com"
git status --short | wc -l                 # 0: nothing yet
echo "foundation" > plan.txt
git status --short                         # ?? plan.txt  (untracked)
git add plan.txt
git status --short                         # A  plan.txt  (staged)
git commit -q -m "Add foundation plan"
git log --oneline | sed 's/^[0-9a-f]* /<hash> /'
git status --short | wc -l                 # 0: clean again
