with CTE_first as(
select
  197 as user_id,
  content_id,
  duration_seconds
from content_items
  where duration_seconds<=(
    select
  avg(session_duration_sec)
    from user_sessions
  where user_id=197
  and session_duration_sec is not null
  )
  order by content_id
)

select 
  user_id,
  content_id,
  duration_seconds
from CTE_first
