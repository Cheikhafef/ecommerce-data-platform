{{ config(materialized='table') }}

select
    oi.order_id,
    oi.order_item_id,

    o.customer_id,
    o.customer_unique_id,

    oi.product_id,
    oi.seller_id,

    oi.product_category_name,
    oi.product_category_name_english,

    oi.seller_city,
    oi.seller_state,

    oi.shipping_limit_date,

    oi.price,
    oi.freight_value,

    oi.price + oi.freight_value as total_item_amount,

    o.order_status,
    o.order_purchase_timestamp

from {{ ref('int_order_items_enriched') }} as oi

left join {{ ref('int_orders_enriched') }} as o
    on oi.order_id = o.order_id