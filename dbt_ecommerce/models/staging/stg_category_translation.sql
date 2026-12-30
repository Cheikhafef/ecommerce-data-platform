{{ config(materialized='view') }}

select
    product_category_name,
    product_category_name_english

from {{ source('ecommerce_silver', 'silver_category_translation') }}
