-- This singular test fails if any minimum_nights < 0

SELECT *
FROM {{ ref('dim_listings_cleansed') }}
WHERE minimum_nights < 0

--dbt test