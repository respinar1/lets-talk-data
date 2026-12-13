-- models/staging/stg_orders.sql
select                                          -- [R]
    order_id,                                   -- [R] keep, rename and cast here only
    customer_id,                                -- [R]
    order_date,                                 -- [R]
    status,                                     -- [R]
    total                                       -- [R]
from {{ source('shop', 'orders') }}             -- [R] reads the declared raw table
