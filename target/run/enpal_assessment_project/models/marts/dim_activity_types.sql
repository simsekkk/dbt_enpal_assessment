
  
    

  create  table "postgres"."public_pipedrive_analytics"."dim_activity_types__dbt_tmp"
  
  
    as
  
  (
    

select *
from "postgres"."public_pipedrive_staging"."stg_activity_types"
  );
  