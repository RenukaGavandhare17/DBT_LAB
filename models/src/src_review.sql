with source_data as (
    select LISTING_ID,
     DATE as review_date,
      REVIEWER_NAME,
       COMMENTS, 
       SENTIMENT
    from {{ source('airbnb', 'reviews') }}
)
select * from source_data
