select
  user_id,
  sum(total_amount)
  from transactions
  where transaction_date >= '2026-03-01' and transaction_date <'2026-03-31'
  group by user_id
