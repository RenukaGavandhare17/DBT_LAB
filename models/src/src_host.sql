with source_data as (
    select *
    from {{ source('airbnb', 'hosts') }}
)

select * from source_data





