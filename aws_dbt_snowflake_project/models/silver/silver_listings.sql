{{ config(
    materialized='incremental',
    unique_key='listing_id',
)
}}

select listing_id,
    host_id,
    property_type,
    room_type,
    city,
    Country,
    Accommodates,
    Bedrooms,
    Bathrooms,
    Price_per_night,
    {{ tag('cast(Price_per_night as int)') }} AS price_category,
    created_at
from {{ ref('bronze_listings') }}
