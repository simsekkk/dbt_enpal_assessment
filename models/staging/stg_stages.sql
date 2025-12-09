with stages_raw as (
    select *
    from {{ source('postgres_public', 'stages') }}
)

select *
from stages_raw