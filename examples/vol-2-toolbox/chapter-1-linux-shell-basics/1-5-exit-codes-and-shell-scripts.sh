#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 1.5 Exit Codes and Shell Scripts
# Run it in an empty scratch folder.

true;  echo "true gives: $?"
false; echo "false gives: $?"
false || echo "ran because the previous failed"
true  && echo "ran because the previous succeeded"
cat > order.sh <<'SCRIPT'
#!/usr/bin/env bash
set -euo pipefail
echo "step 1: start"
ls nosuchfile            # fails, so the script stops here
echo "step 2: never reached"
SCRIPT
chmod +x order.sh
./order.sh 2>/dev/null || echo "order.sh exited with code $?"
false | cat; echo "pipeline without pipefail gives: $?"
set -o pipefail
false | cat; echo "pipeline with pipefail gives: $?"
