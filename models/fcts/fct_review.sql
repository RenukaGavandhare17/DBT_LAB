{{
    config(
        materialized='incremental',
        on_schema_change='fail'
    )
}}
 
WITH src_reviews AS (
    SELECT * FROM {{ ref('src_review') }}
)
 
SELECT
    *
FROM src_reviews
where comments is not null
 
{% if is_incremental() %}
    AND review_date > (SELECT MAX(review_date) FROM {{ this }})
{% endif %}