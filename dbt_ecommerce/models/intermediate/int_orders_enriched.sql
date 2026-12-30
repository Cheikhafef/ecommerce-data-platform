{{ config(materialized='view') }}

select
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    c.customer_unique_id,
    c.customer_city,
    c.customer_state

from {{ ref('stg_orders') }} as o

left join {{ ref('stg_customers') }} as c
    on o.customer_id = c.customer_id