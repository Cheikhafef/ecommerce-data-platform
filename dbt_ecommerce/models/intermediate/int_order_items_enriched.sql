{{ config(materialized='view') }}

select
    oi.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.seller_id,

    oi.shipping_limit_date,
    oi.price,
    oi.freight_value,

    p.product_category_name,
    c.product_category_name_english,

    s.seller_city,
    s.seller_state

from {{ ref('stg_order_items') }} as oi

left join {{ ref('stg_products') }} as p
    on oi.product_id = p.product_id

left join {{ ref('stg_category_translation') }} as c
    on p.product_category_name = c.product_category_name

left join {{ ref('stg_sellers') }} as s
    on oi.seller_id = s.seller_id