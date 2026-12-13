#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.8 .gitignore and Secrets
# Run it in an empty scratch folder.

git init -q -b main safe && cd safe
git config user.name "Site Crew" && git config user.email "crew@example.com"
printf 'SAFE_CODE=1234\n' > .env
printf 'SAFE_CODE=changeme\n' > .env.example
printf '.env\n*.log\n' > .gitignore
echo "debug" > run.log
git status --short                       # .env and run.log are not listed
git check-ignore -v .env | cut -f1       # which rule matched
git add -A && git commit -q -m "Add example config"
git ls-files                             # .env.example and .gitignore only
echo "code leaked" > old.env && git add old.env && git commit -q -m "Oops"
git rm -q --cached old.env && git commit -q -m "Stop tracking old.env"
git log --oneline -- old.env | wc -l     # 2: history still has it
