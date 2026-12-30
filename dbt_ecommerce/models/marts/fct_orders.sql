{{ config(materialized='table') }}

with order_items_agg as (

    select
        order_id,
        count(*) as total_items,
        count(distinct product_id) as total_products,
        count(distinct seller_id) as total_sellers,
        sum(price) as total_revenue,
        sum(freight_value) as total_freight
    from {{ ref('int_order_items_enriched') }}
    group by order_id

)

select
    o.order_id,
    o.customer_id,
    o.customer_unique_id,
    o.customer_city,
    o.customer_state,
    o.order_status,
    o.order_purchase_timestamp,
    to_date(o.order_purchase_timestamp) as order_purchase_date,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    coalesce(i.total_items, 0) as total_items,
    coalesce(i.total_products, 0) as total_products,
    coalesce(i.total_sellers, 0) as total_sellers,

    coalesce(i.total_revenue, cast(0 as decimal(18,2))) as total_revenue,
    coalesce(i.total_freight, cast(0 as decimal(18,2))) as total_freight,

    coalesce(i.total_revenue, cast(0 as decimal(18,2)))
        + coalesce(i.total_freight, cast(0 as decimal(18,2)))
        as total_amount,

    case
        when o.order_delivered_customer_date is not null
         and o.order_purchase_timestamp is not null
        then datediff(
            to_date(o.order_delivered_customer_date),
            to_date(o.order_purchase_timestamp)
        )
        else null
    end as delivery_days

from {{ ref('int_orders_enriched') }} as o

left join order_items_agg as i
    on o.order_id = i.order_id
