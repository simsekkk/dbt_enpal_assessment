{{
    config(
        unique_key='activity_type_id'
    )
}}

select *
from {{ ref('stg_activity_types') }}