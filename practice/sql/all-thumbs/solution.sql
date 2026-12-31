select 
  event_type,
  count(tags)
from event_data
where tags like '%mobile%'
group by event_type
order by event_type asc
