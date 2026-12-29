with CTE_first as(
  select
    product_name,
    category,
    price,
    avg(price)  over(partition by category)as avg_price
  from products
  
),
CTE_second as(
  select
  product_name,
  category,
  price,
  avg_price
  from CTE_first 
  where price>avg_price
)

select *from CTE_second
