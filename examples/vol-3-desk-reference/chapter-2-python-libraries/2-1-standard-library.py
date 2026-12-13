# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 2.1 Standard Library Essentials

import json, csv, io, datetime as dt, argparse, logging
from pathlib import Path
doc = '{"id": 7, "tags": ["a", "b"], "meta": {"ok": true, "n": null}}'
d = json.loads(doc)
print(d["tags"][1], d["meta"]["ok"], d["meta"]["n"])
print(json.dumps({"day": dt.date(2026, 5, 7)}, default=str))
rows = list(csv.DictReader(io.StringIO("id,city\n1,Leeds\n2,York\n")))
print(rows)
p = Path("out/data.csv")
p.parent.mkdir(parents=True, exist_ok=True)
p.write_text("x\n")
print(p.name, p.suffix, p.stem, p.parent.name)
start = dt.datetime(2026, 5, 7, 9, 30, tzinfo=dt.timezone.utc)
print(start.isoformat(), dt.date(2026, 5, 7) + dt.timedelta(days=30))
ap = argparse.ArgumentParser()
ap.add_argument("--date", required=True)
ap.add_argument("--dry-run", action="store_true")
print(ap.parse_args(["--date", "2026-05-07", "--dry-run"]))
