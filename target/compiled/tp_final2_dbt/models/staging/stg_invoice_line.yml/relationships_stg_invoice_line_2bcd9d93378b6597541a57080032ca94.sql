
    
    

with child as (
    select invoice_id as from_field
    from "airbyte_pfinal2"."analytics"."stg_invoice_line"
    where invoice_id is not null
),

parent as (
    select InvoiceId as to_field
    from "airbyte_pfinal2"."main"."Invoice"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


