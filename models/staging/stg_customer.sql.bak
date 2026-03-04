{{ config(materialized='view') }}

select
  InvoiceId      as invoice_id,
  CustomerId     as customer_id,
  InvoiceDate    as invoice_date,
  BillingCity    as billing_city,
  BillingState   as billing_state,
  BillingCountry as billing_country,
  Total          as invoice_total
from {{ source('chinook','Invoice') }}