-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- Sample data for Chapter 1. Run this first, on an empty PostgreSQL database.

CREATE TABLE customers (
  customer_id  integer PRIMARY KEY,
  name         text NOT NULL,
  city         text,
  signup_date  date NOT NULL
);
CREATE TABLE products (
  product_id   integer PRIMARY KEY,
  name         text NOT NULL,
  category     text NOT NULL,
  price        numeric(10,2) NOT NULL
);
CREATE TABLE orders (
  order_id     integer PRIMARY KEY,
  customer_id  integer NOT NULL REFERENCES customers (customer_id),
  order_date   date NOT NULL,
  status       text NOT NULL,
  total        numeric(10,2) NOT NULL
);
CREATE TABLE order_lines (
  order_id     integer NOT NULL REFERENCES orders (order_id),
  line_no      integer NOT NULL,
  product_id   integer NOT NULL REFERENCES products (product_id),
  quantity     integer NOT NULL,
  unit_price   numeric(10,2) NOT NULL,
  PRIMARY KEY (order_id, line_no)
);
CREATE TABLE events (
  event_id     integer,
  user_id      integer,
  event_ts     timestamp,
  kind         text
);
INSERT INTO customers VALUES
 (1,'Ana','Leeds','2026-01-05'), (2,'Ben','York','2026-01-20'),
 (3,'Chloe','Leeds','2026-02-11'), (4,'Dev',NULL,'2026-03-02'),
 (5,'Eli','York','2026-03-15'), (6,'Fay','Hull','2026-04-01');
INSERT INTO products VALUES
 (10,'Pen','Stationery',2.50), (11,'Notebook','Stationery',4.00),
 (12,'Lamp','Home',20.00), (13,'Chair','Home',45.00), (14,'Mug','Kitchen',6.00);
INSERT INTO orders VALUES
 (100,1,'2026-05-01','paid',9.00), (101,1,'2026-05-03','paid',20.00),
 (102,2,'2026-05-03','refunded',45.00), (103,3,'2026-05-04','paid',14.00),
 (104,3,'2026-05-06','paid',6.00), (105,2,'2026-05-07','paid',49.00),
 (106,5,'2026-05-07','pending',2.50);
INSERT INTO order_lines VALUES
 (100,1,10,2,2.50), (100,2,11,1,4.00), (101,1,12,1,20.00), (102,1,13,1,45.00),
 (103,1,14,1,6.00), (103,2,11,2,4.00), (104,1,14,1,6.00), (105,1,13,1,45.00),
 (105,2,11,1,4.00), (106,1,10,1,2.50);
INSERT INTO events VALUES
 (1,1,'2026-05-01 09:00','login'), (2,1,'2026-05-01 09:05','view'),
 (2,1,'2026-05-01 09:05','view'), (3,2,'2026-05-01 10:00','login'),
 (4,1,'2026-05-02 09:00','login'), (5,2,'2026-05-02 11:30','purchase'),
 (6,1,'2026-05-03 09:00','login'), (7,2,'2026-05-03 12:00','login');
