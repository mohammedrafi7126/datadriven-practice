select
  t.user_id,
  count(*) as purchase_count
from transactions t
inner join products p
on t.product_id=p.product_id
where p.category = 'Electronics'
group by user_id
order by count(*)  desc
