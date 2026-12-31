with CTE_first as (
  select
  u.username,
  min(t.transaction_date)  as first_purchase,
  max(t.transaction_date)  as first_purchase,
  sum(t.total_amount)
  from users u
  inner join transactions t
  on u.user_id = t.user_id
  group by u.username
)






select * from CTE_first
