{{ config(
    materialized='incremental',
    unique_key='host_id'
) }}

SELECT
    host_id,
    REPLACE(host_name, ' ', '_') AS host_name,
    host_since,
    IS_SUPERHOST,
    response_rate,
    {{ resrate('response_rate') }} AS response_rate_category,
    created_at
FROM {{ ref('bronze_hosts') }}
