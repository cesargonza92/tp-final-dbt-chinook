
  
  create view "airbyte_pfinal2"."analytics"."int_sales_enriched__dbt_tmp" as (
    

select
  l.invoice_line_id,
  l.invoice_id,
  i.invoice_date,
  i.customer_id,

  c.first_name,
  c.last_name,
  c.customer_city,
  c.customer_state,
  c.customer_country,
  c.customer_email,
  c.support_rep_id,

  i.billing_city,
  i.billing_state,
  i.billing_country,

  l.track_id,
  t.track_name,
  t.album_id,
  t.genre_id,
  t.media_type_id,
  t.milliseconds,

  l.quantity,
  l.unit_price,
  (l.quantity * l.unit_price) as line_total

from "airbyte_pfinal2"."analytics"."stg_invoice_line" l
join "airbyte_pfinal2"."analytics"."stg_invoice" i on i.invoice_id = l.invoice_id
left join "airbyte_pfinal2"."analytics"."stg_customer" c on c.customer_id = i.customer_id
left join "airbyte_pfinal2"."analytics"."stg_track" t on t.track_id = l.track_id
  );
