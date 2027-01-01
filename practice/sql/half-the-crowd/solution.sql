with CTE_first as(
select
  endpoint,
  count(*) as total_calls,
  count(case when status = 200 then 1 end) as sucessful_calls
from api_calls
group by endpoint
),
CTE_second as(
select
  *,
  max(total_calls) over() as busiest_endpoint
from CTE_first
)

select 
  endpoint,
  sucessful_calls
from CTE_second
where total_calls >= busiest_endpoint/2.0
order by sucessful_calls asc
