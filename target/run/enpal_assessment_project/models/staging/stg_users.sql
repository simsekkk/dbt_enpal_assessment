
  create view "postgres"."public_pipedrive_staging"."stg_users__dbt_tmp"
    
    
  as (
    with users_raw as (
    select *
    from "postgres"."public"."users"
)
, final as (
    select id as user_id,
        name as user_name,
        email,
        modified as modified_timestamp
    from users_raw
    )

select *
from final
  );