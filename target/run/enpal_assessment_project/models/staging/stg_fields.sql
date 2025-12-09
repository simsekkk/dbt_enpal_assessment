
  create view "postgres"."public_pipedrive_staging"."stg_fields__dbt_tmp"
    
    
  as (
    with fields_raw as (
    select *
    from "postgres"."public"."fields"
)

, final as (
    select
        f.id as field_id,
        f.field_key,
        f.name as field_name,
        (field.value->>'id')::int AS option_id,
        field.value->>'label' AS option_label
    from fields_raw f
    left join lateral jsonb_array_elements(f.field_value_options) as field(value) on true
    )

select *
from final
  );