{{ config(materialized='view') }}

select
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value

from {{ source('ecommerce_silver', 'silver_order_payments') }}