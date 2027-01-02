select
    user_id,
    concat(
        year(transaction_date),
        '-',
        right('0' + cast(month(transaction_date) AS VARCHAR(2)), 2)
    ) AS month,
    count(*) AS transaction_count
from transactions
group by
    user_id,
    year(transaction_date),
    month(transaction_date)
order by
    user_id,
    year(transaction_date),
    month(transaction_date);
