# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 2.2 requests: Calling APIs

import time, requests
def get_json(url, params=None, tries=4):
    for attempt in range(tries):
        try:
            resp = requests.get(url, params=params, timeout=10)
            if resp.status_code in (429, 500, 502, 503, 504):
                raise requests.exceptions.RequestException(f"retryable {resp.status_code}")
            resp.raise_for_status()
            return resp.json()
        except requests.exceptions.RequestException:
            if attempt == tries - 1:
                raise
            time.sleep(2 ** attempt)        # 1s, 2s, 4s
def fetch_all(url):
    page, out = 1, []
    while True:
        batch = get_json(url, params={"page": page})
        if not batch:
            return out
        out.extend(batch)
        page += 1
import requests
req = requests.Request("GET", "https://api.example.com/items",
                       params={"page": 2, "q": "a b"}).prepare()
print(req.url)
try:
    requests.get("http://localhost:9/x", timeout=2)
except requests.exceptions.RequestException as e:
    print(type(e).__name__)
