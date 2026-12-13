# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 3.2 Git Commands: examples. Run in an empty scratch folder.

git init -b main
echo a > a.txt && git add a.txt && git commit -m "add a"
git switch -c feature
echo b >> a.txt && git commit -am "edit a"
git log --oneline
git diff main --stat
git switch main && git merge feature
echo c >> a.txt && git stash
git stash list
