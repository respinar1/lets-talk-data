#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 1.1 Navigating and Files
# Run it in an empty scratch folder.

mkdir -p library/room1            # -p creates parents and does not fail if it exists
cd library/room1
pwd | sed 's#.*/library#library#'   # show the path relative to the library
printf 'line one\nline two\nline three\n' > note.txt
ls -la                            # note.txt is listed with its size
cp note.txt copy.txt              # copy
mv copy.txt renamed.txt           # rename
head -n 1 note.txt                # first line
tail -n 1 note.txt                # last line
grep 'two' note.txt               # lines that contain "two"
ls                                # check before deleting
rm renamed.txt
ls
