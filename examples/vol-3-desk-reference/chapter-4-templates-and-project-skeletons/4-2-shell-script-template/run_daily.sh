#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 4.2 Shell Script Template

# [R] stop on error, on an unset variable, or on a failed pipe stage
set -euo pipefail
# [O] safer word splitting in loops
IFS=$'\n\t'
# [O] help text; errors go to stderr, exit code 2 means a usage error
usage() {
  echo "Usage: $0 YYYY-MM-DD" >&2
  exit 2
}
# [R] exactly one argument expected: the date to process
[[ $# -eq 1 ]] || usage
RUN_DATE="$1"
# [O] reject a badly formed date
[[ "$RUN_DATE" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || usage
# [R] fail early if a needed setting is missing
: "${DATABASE_URL:?DATABASE_URL is not set}"
# [O] private scratch folder, removed even when the script fails
WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT
# [O] timestamped messages in UTC
log() { echo "$(date -u +%FT%TZ) $*"; }
log "start run_date=$RUN_DATE"
# [R] each step stops the script if it fails (because of set -e)
python -m pipeline.extract --date "$RUN_DATE" --out "$WORKDIR/raw.csv"
python -m pipeline.load --date "$RUN_DATE" --in "$WORKDIR/raw.csv"
log "done run_date=$RUN_DATE"
