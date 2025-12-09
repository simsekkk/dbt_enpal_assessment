
  create view "postgres"."public_pipedrive_staging"."stg_stages__dbt_tmp"
    
    
  as (
    with stages_raw as (
    select *
    from "postgres"."public"."stages"
)

select *
from stages_raw
  );