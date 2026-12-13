-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.9 Writing Data: INSERT, UPDATE, DELETE, Upsert and MERGE. PostgreSQL: run after 1-0-sample-data.sql.

CREATE TABLE stock (product_id integer PRIMARY KEY, qty integer NOT NULL);
INSERT INTO stock VALUES (10,5), (11,3);
INSERT INTO stock VALUES (10,9) ON CONFLICT (product_id) DO UPDATE SET qty = EXCLUDED.qty;
INSERT INTO stock VALUES (12,1) ON CONFLICT (product_id) DO NOTHING;
INSERT INTO stock VALUES (12,7) ON CONFLICT (product_id) DO NOTHING;
CREATE TABLE incoming (product_id integer, qty integer);
INSERT INTO incoming VALUES (10,2), (13,4);
MERGE INTO stock s USING incoming i ON s.product_id = i.product_id
WHEN MATCHED THEN UPDATE SET qty = s.qty + i.qty
WHEN NOT MATCHED THEN INSERT (product_id, qty) VALUES (i.product_id, i.qty);
