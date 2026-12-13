#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.3 Branches and Merging
# Run it in an empty scratch folder.

git init -q -b main road && cd road
git config user.name "Site Crew" && git config user.email "crew@example.com"
echo "gravel" > surface.txt && git add . && git commit -q -m "Gravel road"
git switch -q -c asphalt                  # side track
echo "asphalt" > surface.txt && git commit -qam "Lay asphalt"
git switch -q main
cat surface.txt                           # still gravel on main
git merge asphalt | grep -c "Fast-forward"   # 1: main had not moved
cat surface.txt                           # asphalt now
git branch -d asphalt
git branch                                # only main
git log --oneline | wc -l                 # 2
