{{
    config(
        materialized='incremental'
    )
}}

with deal_changes_raw as (
    select *
    from {{ ref('stg_deal_changes') }}
    
    {% if is_incremental() %}

    where change_time >= (select max(synced_at) - interval '3 day' from {{this}} )
    
    {% endif %}
)

select *,
    current_timestamp as synced_at
from deal_changes_raw 