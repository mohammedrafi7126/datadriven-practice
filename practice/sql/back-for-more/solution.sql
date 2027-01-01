select
  u.username,
  count(*) as session_count
  from users u
  inner join user_sessions s
  on u.user_id = s.user_id
  group by u.username
   having count(*)>=3
  order by session_count desc
