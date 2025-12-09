
  
    

  create  table "postgres"."public_pipedrive_analytics"."dim_date__dbt_tmp"
  
  
    as
  
  (
    

with dates as (
    select 
        generate_series('2024-01-01'::date, '2025-12-31'::date, interval '1 day') as full_date
        )

select
    full_date::date as date,
    extract(year from full_date)::int as year,
    extract(month from full_date)::int as month,
    extract(day from full_date)::int as day_of_month,
    extract(quarter from full_date)::int as quarter,
    to_char(full_date, 'Day') as day_name,
    extract(isodow from full_date) as isoday_of_week, -- 1=Monday & 7=Sunday
    extract(doy from full_date)::int as day_of_year,
    row_number() over(order by full_date) as date_id
from dates
  );
  