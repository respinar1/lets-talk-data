#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.7 Undoing Changes
# Run it in an empty scratch folder.

git init -q -b main undo && cd undo
git config user.name "Site Crew" && git config user.email "crew@example.com"
echo "good wall" > wall.txt && git add . && git commit -q -m "Good wall"
echo "bad wall"  > wall.txt && git commit -qam "Oops"
echo "scribble"  > wall.txt                     # unsaved edit
git restore wall.txt                            # discard it
cat wall.txt                                    # bad wall (last commit)
git revert --no-edit HEAD > /dev/null
cat wall.txt                                    # good wall again
git log --oneline | wc -l                       # 3: history only grew
git reset -q --soft HEAD~1                      # undo the revert commit, keep it staged
git status --short                              # M  wall.txt
git reflog | wc -l                              # entries exist to recover from
