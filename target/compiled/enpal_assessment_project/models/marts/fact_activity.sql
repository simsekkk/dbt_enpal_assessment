

with activity_raw as (
    select *
    from "postgres"."public_pipedrive_staging"."stg_activity"
    
    

    where due_timestamp >= (select max(synced_at) - interval '3 day' from "postgres"."public_pipedrive_analytics"."fact_activity" )
    
    
)

select *,
    current_timestamp as synced_at
from activity_raw