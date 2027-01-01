with CTE_first as(
  select
    count(p.product_name) as total
  from products p
),
CTE_second as (
  select
    count(product_name) as totall
  from products p
  where in_stock = 'true'
  and rating >= 4.0
)
select 
  cast((totall*100.0)/nullif(total,0) as decimal (10,3)) as pct_in_stock_high_rated
from CTE_first
cross join CTE_second
