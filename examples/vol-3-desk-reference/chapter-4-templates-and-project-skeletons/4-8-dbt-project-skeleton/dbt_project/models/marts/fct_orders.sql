-- models/marts/fct_orders.sql
-- [O] only new or changed rows
{{ config(materialized='incremental', unique_key='order_id') }}
select
    order_id,
    customer_id,
    order_date,
    total
-- [R] ref() builds the dependency graph
from {{ ref('stg_orders') }}
-- [O] business rule
where status = 'paid'
-- [O] true on runs after the first
{% if is_incremental() %}
  -- [O] lookback for late rows
  and order_date >= (select max(order_date) from {{ this }}) - interval '3 days'
{% endif %}
