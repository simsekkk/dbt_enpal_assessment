

with deal_changes as (
    select date_trunc('month', deal_ch.change_timestamp)::date as month,
           ds.stage_name as kpi_name,
           concat('Step ', ds.stage_id) as Funnel_Step,
           deal_ch.deal_id
    from "postgres"."public_pipedrive_analytics"."fact_deal_changes" deal_ch
    left join "postgres"."public_pipedrive_analytics"."dim_stages" ds
        on deal_ch.stage_id = ds.stage_id
    where deal_ch.changed_field_key = 'stage_id'

    

        and deal_ch.change_timestamp >= (select max(month) - interval '1 month' from "postgres"."public_pipedrive_analytics"."rep_sales_funnel_monthly" )
    
    
)

, activity as (
    select date_trunc('month', a.due_timestamp)::date as month,
           case
               when at.activity_type_id in (3, 4) then ds.stage_name
               else at.activity_type_name end as kpi_name,
           concat('Step ',
                  case activity_type_id
                    when 1 then '2.1'
                    when 2 then '3.1'
                    when 3 then '8'
                    when 4 then '8'
                    end) as Funnel_Step,
        a.deal_id
    from "postgres"."public_pipedrive_analytics"."fact_activity" a
    left join "postgres"."public_pipedrive_analytics"."dim_activity_types" at
        on a.activity_type = at.activity_type
    left join "postgres"."public_pipedrive_analytics"."dim_stages" ds
        on ds.stage_id = 8          --  Step 8 stage name dynamically pulled
    where a.is_done
        and at.is_active

    

        and a.due_timestamp >= (select max(month) - interval '1 month' from "postgres"."public_pipedrive_analytics"."rep_sales_funnel_monthly" )
    
    
)

, all_events as (
    select * from deal_changes
    union all
    select * from activity
)

, final as (
    select month,
       kpi_name,
       funnel_step,
       count(distinct deal_id) as deals_count
    from all_events
    group by 1,2,3
    order by 1,2,3
    )

select * from final

/* If we want to show no deal kpis on report_months

, all_events as (
    select * from deal_changes
    union all
    select * from activity
)

, kpis as (
    select distinct Funnel_Step, kpi_name
    from all_events
)

, helper as (
    select dd.date as month, k.Funnel_Step, k.kpi_name
    from "postgres"."public_pipedrive_analytics"."dim_date" dd
    cross join kpis k
    where dd.day_of_month = 1
      and dd.date between '2024-01-01' and now()
)

, final as (
    select h.month, 
        h.funnel_step, 
        h.kpi_name,
        count(distinct deal_id) as deals_count
    from helper h 
        left join all_events ae 
            on h.month = ae.month and h.funnel_step = ae.funnel_step and h.kpi_name = ae.kpi_name
    group by 1, 2, 3
    )

select * from final
*/