with CTE_first as(
select
  concat(first_name,' ',last_name) as full_name,
  customer_id,
  country
from customers
)
select 
  full_name,
  customer_id,
  country
from CTE_first
order by full_name,customer_id
