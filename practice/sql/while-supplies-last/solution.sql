with CTE_sold as (
  select
    p.category,
    ROW_NUMBER() OVER (
            PARTITION BY p.category, t.product_id
            ORDER BY t.transaction_id
        ) AS rn,
    sum(total_amount) over(partition by category  ) as total_revenue
    from transactions t
    left join products p
    on t.product_id = p.product_id
    where in_stock ='true'
),
CTE_result as(
  select
  category,
  sum(case when rn=1 then 1 else 0 end) over(partition by category) as product_sold,
  total_revenue
  from CTE_sold
)
select distinct 
    category,
    product_sold,
    total_revenue
from 
CTE_result
order by total_revenue desc
