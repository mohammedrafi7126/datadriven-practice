with CTE_first as(
  select 
    product_id,
    substring(product_name,1,3) as name_prefix
  from products
)

select * from CTE_first
