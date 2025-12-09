
  
    

  create  table "postgres"."public_pipedrive_analytics"."dim_fields__dbt_tmp"
  
  
    as
  
  (
    select *
from "postgres"."public_pipedrive_staging"."stg_fields"
  );
  