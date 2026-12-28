select
  count(*) as low_severity_count
from dq_checks 
where severity='low'
 AND run_at >= '2026-01-01'
  AND run_at < '2027-01-01';
