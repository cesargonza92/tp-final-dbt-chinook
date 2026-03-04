
  
    
    

    create  table
      "airbyte_pfinal2"."analytics"."obt_chinook_sales__dbt_tmp"
  
    as (
      

select
  -- grain
  invoice_line_id,

  -- keys
  invoice_id,
  track_id,
  customer_id,

  -- date + derivadas (DuckDB soporta extract)
  invoice_date,
  extract(year  from invoice_date) as invoice_year,
  extract(month from invoice_date) as invoice_month,
  extract(day   from invoice_date) as invoice_day,

  -- customer
  first_name,
  last_name,
  customer_city,
  customer_state,
  customer_country,
  customer_email,
  support_rep_id,

  -- billing
  billing_city,
  billing_state,
  billing_country,

  -- track
  track_name,
  album_id,
  genre_id,
  media_type_id,
  milliseconds,

  -- measures
  quantity,
  unit_price,
  line_total

from "airbyte_pfinal2"."analytics"."int_sales_enriched"
    );
  
  