select
  svc_name,
  max(count)
  from err_tracks
  where first_at >='01-01-2026' and
  first_at<'2026-06-01'
  group by svc_name
  order by count desc
