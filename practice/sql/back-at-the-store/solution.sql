with CTE_first as (
  select
    cast(count(*) as float)/count(distinct (user_id)) as avg_sessions_per_user
  from user_sessions
  
)


select * from CTE_first
