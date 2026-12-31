with CTE_first as(
  select 
    t.transaction_id,
    s.session_id,
    u.username
  from transactions t
  inner join user_sessions s
  on t.user_id=s.user_id
  inner join users u
  on t.user_id=u.user_id
)

select distinct
  username
from CTE_first
order by username asc
