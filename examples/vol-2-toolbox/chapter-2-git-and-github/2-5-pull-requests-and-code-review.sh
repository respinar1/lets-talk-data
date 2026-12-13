#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.5 Pull Requests and Code Review
# Run inside your own repository on GitHub. Needs a GitHub account and the gh CLI.

git switch -c asphalt-surface
git add surface.txt
git commit -m "Lay asphalt on the east stretch"
git push -u origin asphalt-surface
gh pr create --base main --title "Lay asphalt on the east stretch" \
  --body "Why: gravel washes out. What: east stretch only. Tested: drainage check passed."
gh pr checks          # see automated checks
gh pr merge --squash  # after approval
