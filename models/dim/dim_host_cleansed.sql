with src_host as (
    select
        *
    from {{ ref('src_host') }}
)

select
    id as host_id,
    coalesce(name, 'Anonymous') as host_name,
    is_superhost,
    created_at,
    updated_at
from src_host
