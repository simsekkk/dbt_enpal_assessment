
  create view "postgres"."public_pipedrive_staging"."stg_activity_types__dbt_tmp"
    
    
  as (
    with activity_types_raw as (
    select *
    from "postgres"."public"."activity_types"
)

, final as (
    select id as activity_type_id,
        name as activity_type_name,
        cast(active as boolean) as is_active,
        type as activity_type
    from activity_types_raw
    )

select *
from final
  );