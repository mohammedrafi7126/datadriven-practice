select top 100
  a.call_id as call_id_1,
  a.latency as latency_1,
  b.call_id as call_id_2,
  b.latency as latency_2
from api_calls a
inner join api_calls b
on a.endpoint =b.endpoint
and a.call_id<b.call_id 
and a.latency is not null
order by 
  a.latency asc,
  b.latency asc
