with CTE_first as(
select
  log_id,
  server_name,
  log_level,
  message,
  response_time_ms,
  log_timestamp,
  datepart(hour,log_timestamp) as log_hour
  from server_logs
)

select 
    log_id,
  server_name,
  log_level,
  message,
  response_time_ms,
  log_timestamp,
  datepart(hour,log_timestamp)
from CTE_first
where log_hour < 12 
and 
log_level = 'WARN'
