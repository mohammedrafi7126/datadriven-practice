select
  svc_name,
  count(resolved) as resolved_count,
  count(case when resolved is null then 1 end) as unresolved_count
from alert_events
group by svc_name
