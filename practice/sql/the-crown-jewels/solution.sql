with CTE_product as (
select
  p.product_name,
  sum(t.total_amount) as total_revenue
from products p
inner join transactions t
on p.product_id = t.product_id 
group by p.product_name
),
CTE_rank as(
  select
  product_name,
  total_revenue,
  dense_rank() over(order by total_revenue desc) as rnk
  from CTE_product
)

select
  product_name,
  total_revenue
from CTE_rank
where rnk <= 5
order by rnk asc
