#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.4 Remotes: Clone, Fetch, Pull and Push
# Run it in an empty scratch folder.

git init -q --bare -b main office.git         # the head-office archive
git clone -q office.git crewA && git clone -q office.git crewB
for c in crewA crewB; do git -C $c config user.name "$c" ; git -C $c config user.email "$c@example.com"; done
cd crewA
echo "page 1" > album.txt && git add . && git commit -q -m "Page 1"
git push -q -u origin main
cd ../crewB
git fetch -q
git log --oneline origin/main | wc -l         # 1 commit waiting on the remote
git pull -q
cat album.txt                                 # page 1
echo "page 2" >> album.txt && git commit -qam "Page 2" && git push -q
cd ../crewA && git pull -q && wc -l < album.txt   # 2 lines
git remote | head -n 1                        # origin
