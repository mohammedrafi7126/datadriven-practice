with CTE_first as(
select
  started as event_time,
  1 as change_value
  from batch_jobs
  union all
    select 
      ended,
      -1
      from batch_jobs
      where ended is not null
      
),
CTE_second as(
  select
  event_time,
  sum(change_value) as change_value
  from CTE_first
  group by event_time
),
CTE_third as (
  select
  event_time,
  sum(change_value) over(order by event_time rows unbounded preceding) as active_slots
from CTE_second
)
select 
  max(active_slots) as peak
from CTE_third
