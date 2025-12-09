
      
  
    

  create  table "postgres"."public_pipedrive_analytics"."fact_deal_changes__dbt_tmp"
  
  
    as
  
  (
    

with deal_changes_raw as (
    select *
    from "postgres"."public_pipedrive_staging"."stg_deal_changes"
    
    
)

select *,
    current_timestamp as synced_at
from deal_changes_raw
  );
  
  