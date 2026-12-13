# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 2.3 psycopg2. Needs DATABASE_URL set and the Chapter 1 sample data loaded.

import os
import psycopg2
from psycopg2.extras import execute_values
conn = psycopg2.connect(os.environ["DATABASE_URL"])
try:
    with conn:                                   # one transaction
        with conn.cursor() as cur:
            cur.execute("SELECT count(*) FROM customers WHERE city = %s", ("Leeds",))
            print(cur.fetchone()[0])
            execute_values(
                cur,
                "INSERT INTO stock (product_id, qty) VALUES %s "
                "ON CONFLICT (product_id) DO UPDATE SET qty = EXCLUDED.qty",
                [(10, 9), (11, 3)],
            )
finally:
    conn.close()
