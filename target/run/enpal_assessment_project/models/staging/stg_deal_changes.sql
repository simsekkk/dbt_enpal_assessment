
  create view "postgres"."public_pipedrive_staging"."stg_deal_changes__dbt_tmp"
    
    
  as (
    with deal_changes_raw as (
    select *
    from "postgres"."public"."deal_changes"
)

, final as (
    select deal_id,
        change_time as change_timestamp,
        changed_field_key,
        case when changed_field_key = 'add_time' then new_value::timestamp else null end as add_timestamp,
        case when changed_field_key = 'user_id' then new_value::numeric else null end as user_id,
        case when changed_field_key = 'stage_id' then new_value::numeric else null end as stage_id,
        case when changed_field_key = 'lost_reason' then new_value::numeric else null end as lost_reason_id
    from deal_changes_raw
    )

select *
from final
  );