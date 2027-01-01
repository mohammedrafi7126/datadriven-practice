select 
  content_type,
  count(viewed_at) as view_count
from content_items i
inner join content_views v
on v.content_id= i.content_id
group by content_type
