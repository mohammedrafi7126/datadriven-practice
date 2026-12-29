with CTE_first as(
select 
  creator_id,
  count(*)  as count
from content_items
group by creator_id
having count>=4 
)
select 
  creator_id
from CTE_first
where creator_id is not null
