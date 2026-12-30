{{ config(materialized='table') }}

select
    customer_unique_id,
    max(customer_city) as customer_city,
    max(customer_state) as customer_state

from {{ ref('int_orders_enriched') }}

group by customer_unique_id