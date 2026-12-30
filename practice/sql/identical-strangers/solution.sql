with CTE_first as (
  select 
    call_id,
    rtrim(endpoint) as endpoint
  from api_calls
)

select * from CTE_first
