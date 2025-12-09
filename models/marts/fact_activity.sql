{{
    config(
        materialized='incremental'
    )
}}

with activity_raw as (
    select *
    from {{ ref('stg_activity') }}
    
    {% if is_incremental() %}

    where due_timestamp >= (select max(synced_at) - interval '3 day' from {{this}} )
    
    {% endif %}
)

select *,
    current_timestamp as synced_at
from activity_raw 