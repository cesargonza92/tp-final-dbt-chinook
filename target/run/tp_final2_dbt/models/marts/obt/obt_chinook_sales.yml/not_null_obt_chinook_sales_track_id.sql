
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select track_id
from "airbyte_pfinal2"."analytics"."obt_chinook_sales"
where track_id is null



  
  
      
    ) dbt_internal_test