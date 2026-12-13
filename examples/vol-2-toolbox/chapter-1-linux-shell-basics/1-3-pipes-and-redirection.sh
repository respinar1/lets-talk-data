#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 1.3 Pipes and Redirection
# Run it in an empty scratch folder.

printf 'paris\nrome\nparis\noslo\nrome\nparis\n' > parcels.txt
sort parcels.txt | uniq -c | sort -rn      # count per city, biggest first
grep -c paris parcels.txt                  # how many lines match
sort parcels.txt | uniq | wc -l            # number of distinct cities
ls nosuchfile > out.txt 2> err.txt || true # error goes to err.txt, not the screen
wc -l < err.txt                            # err.txt has one line
printf 'extra\n' >> parcels.txt            # append, keep the old lines
wc -l < parcels.txt
