# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 2.4 pandas: Tables in Memory

import pandas as pd
df = pd.DataFrame({
    "city":  ["Leeds", "York", "Leeds", None],
    "total": [9.0, 45.0, 20.0, 6.0],
    "day":   ["2026-05-01", "2026-05-03", "2026-05-03", "2026-05-04"],
})
df["day"] = pd.to_datetime(df["day"])
print(df.groupby("city", dropna=False)["total"].agg(["count", "sum"]).reset_index())
print(df.dropna(subset=["city"]).shape, df["total"].mean())
cities = pd.DataFrame({"city": ["Leeds", "York"], "pop": [800, 200]})
print(df.merge(cities, on="city", how="left")["pop"].tolist())
print(df.drop_duplicates(subset=["city"]).shape[0])
