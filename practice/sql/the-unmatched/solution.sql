with CTE_first as(
  select
    'inner_join' as join_type,
     count(*) from users u
  inner join ad_impressions a
  on u.user_id = a.user_id
),
CTE_second as(
  select 
    'left_join' as join_type,
     count(*) from users u
  left join ad_impressions a
  on u.user_id = a.user_id
),
 CTE_third as(
  select 
    'full_outer_join' as join_type,
     count(*) from users u
  full outer join ad_impressions a
  on u.user_id = a.user_id
)
select * from CTE_first
union all
  select * from CTE_second
  union all
    select * from CTE_third
