with users_raw as (
    select *
    from {{ source('postgres_public', 'users') }}
)
, final as (
    select id as user_id,
        name as user_name,
        email,
        modified as modified_timestamp
    from users_raw
    )

select *
from final