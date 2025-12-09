with activity_types_raw as (
    select *
    from {{ source('postgres_public', 'activity_types') }}
)

, final as (
    select id as activity_type_id,
        name as activity_type_name,
        cast(active as boolean) as is_active,
        type as activity_type
    from activity_types_raw
    )

select *
from final