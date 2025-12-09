
  create view "postgres"."public_pipedrive_staging"."stg_activity__dbt_tmp"
    
    
  as (
    with activity_raw as (
    select *
    from "postgres"."public"."activity"
)

, final as (
    select activity_id,
        type as activity_type,
        assigned_to_user as assigned_user,
        deal_id, 
        cast(done as boolean) as is_done,  --source is boolean but put this here in case of errors.
        due_to as due_timestamp
    from activity_raw
    )

select *
from final
  );