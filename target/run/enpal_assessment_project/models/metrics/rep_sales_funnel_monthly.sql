
      
        delete from "postgres"."public_pipedrive_analytics"."rep_sales_funnel_monthly" as DBT_INTERNAL_DEST
        where (month, funnel_step) in (
            select distinct month, funnel_step
            from "rep_sales_funnel_monthly__dbt_tmp113336094552" as DBT_INTERNAL_SOURCE
        );

    

    insert into "postgres"."public_pipedrive_analytics"."rep_sales_funnel_monthly" ("month", "kpi_name", "funnel_step", "deals_count")
    (
        select "month", "kpi_name", "funnel_step", "deals_count"
        from "rep_sales_funnel_monthly__dbt_tmp113336094552"
    )
  