{{
    config(
        unique_key='user_id'
    )
}}

select *
from {{ ref('stg_users') }}