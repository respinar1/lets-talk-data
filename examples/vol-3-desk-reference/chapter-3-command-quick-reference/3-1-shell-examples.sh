# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 3.1 Shell Commands: examples. Run in an empty scratch folder.

printf 'a,b\n1,x\n2,y\n' | cut -d, -f2 | tail -n +2 | wc -l
printf 'b\na\nb\n' | sort | uniq -c | sort -rn | head -1
ls /nonexistent 2>/dev/null; echo "exit=$?"
chmod 750 a.txt; stat -c %A a.txt
