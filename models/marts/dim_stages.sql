{{
    config(
        unique_key='stage_id'
    )
}}

select *
from {{ ref('stg_stages') }}