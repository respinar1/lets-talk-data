#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 2.9 Commit Messages and Workflow
# Run it in an empty scratch folder.

git init -q -b main captions && cd captions
git config user.name "Site Crew" && git config user.email "crew@example.com"
echo "slab" > slab.txt && git add .
git commit -q -m "Pour east slab after rain delay" \
  -m "The west slab was poured first because the east side was flooded. The east side is dry as of today."
git log -1 --format='%s'                  # the summary line
git log -1 --format='%b' | wc -w          # body words
git blame slab.txt | awk '{print $2, $3}' | tr -d '('   # who wrote the line
