with stages_raw as (
    select *
    from "postgres"."public"."stages"
)

select *
from stages_raw