with CTE_first as (
  select 
    endpoint,
    count( distinct user_id)  as user_count
  from api_calls
  group by endpoint
)

select * from CTE_first
order by user_count desc
