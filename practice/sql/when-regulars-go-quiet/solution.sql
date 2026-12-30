with CTE_first as(
select 
  user_id,
  transaction_date,
  lead(transaction_date) over(partition by user_id order by transaction_date asc) as next_purchase
from transactions
),
CTE_second as (
select
  user_id,
  datediff(day,transaction_date,next_purchase) as diff
from CTE_first
)
select distinct
  user_id
  from CTE_second
  where diff between 65 and 80
  order by user_id asc
