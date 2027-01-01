with CTE_first as (
select
  user_id,
  count(session_id) as session_count
from user_sessions
group by user_id
)

select 
  user_id,
  session_count
from CTE_first
where session_count>3
