-- models/staging/stg_orders.sql
select
    order_id,
    cast(order_date as date) as order_date,
    cast(amount as numeric)  as amount
from {{ source('shop', 'raw_orders') }}
