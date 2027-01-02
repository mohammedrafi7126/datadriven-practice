select
  user_id,
  session_duration_sec,
  row_number() over(partition by user_id order by session_duration_sec desc) as session_position
  from user_sessions
  where session_duration_sec is not null
  order by session_position
