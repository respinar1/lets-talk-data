-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.8 Tables, Keys and Constraints. PostgreSQL: run after 1-0-sample-data.sql.

CREATE TABLE shipments (
  shipment_id  integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  order_id     integer NOT NULL REFERENCES orders (order_id),
  shipped_at   timestamp,
  carrier      text NOT NULL DEFAULT 'post',
  weight_kg    numeric(6,2) CHECK (weight_kg > 0),
  UNIQUE (order_id, carrier)
);
CREATE INDEX idx_shipments_order ON shipments (order_id);
ALTER TABLE shipments ADD COLUMN notes text;
DROP TABLE shipments;
