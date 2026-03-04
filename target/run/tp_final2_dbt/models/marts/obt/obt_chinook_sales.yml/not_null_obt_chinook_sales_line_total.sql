
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select line_total
from "airbyte_pfinal2"."analytics"."obt_chinook_sales"
where line_total is null



  
  
      
    ) dbt_internal_test