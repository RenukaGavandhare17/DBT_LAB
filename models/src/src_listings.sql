with source_data as (
    select *
    from {{ source('airbnb', 'listings') }}
)

select * from source_data
