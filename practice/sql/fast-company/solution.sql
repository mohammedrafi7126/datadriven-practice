with CTE_first as(
  select
    endpoint,
    avg(latency)  as avg_latency
  from api_calls
  group by endpoint
),
CTE_second as(
  select
    endpoint,
    avg_latency,
    dense_rank() over(order by avg_latency asc) as rnk
  from CTE_first
)
select 
  endpoint,
  avg_latency
from CTE_second
where rnk <=3
