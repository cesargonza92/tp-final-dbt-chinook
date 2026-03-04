
  
  create view "airbyte_pfinal2"."analytics"."stg_customer__dbt_tmp" as (
    

select
  CustomerId   as customer_id,
  FirstName    as first_name,
  LastName     as last_name,
  Country      as customer_country,
  City         as customer_city,
  State        as customer_state,
  Email        as customer_email,
  SupportRepId as support_rep_id
from "airbyte_pfinal2"."main"."Customer"
  );
