{{ config(
    materialized = 'table'
) }}
with listings as (
    select *
    from {{ ref('dim_listings_cleansed') }}
),
hosts as (
    select *
    from {{ ref('dim_host_cleansed') }}
)
select
    l.LISTING_ID,
    l.LISTING_URL,
    l.LISTING_NAME,
    l.ROOM_TYPE,
    l.MINIMUM_NIGHTS,
    l.HOST_ID,
    l.PRICE,
    l.CREATED_AT as LISTING_CREATED_AT,
    l.UPDATED_AT as LISTING_UPDATED_AT,
    h.HOST_NAME,
    h.IS_SUPERHOST,
    h.CREATED_AT as HOST_CREATED_AT,
    h.UPDATED_AT as HOST_UPDATED_AT

from listings l
left join hosts h
    on l.HOST_ID = h.HOST_ID
