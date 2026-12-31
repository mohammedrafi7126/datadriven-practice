select
  lower(page_url) as page_url,
  count(viewed_at) as  view_count
  from page_views
  group by lower(page_url)
  order by count(viewed_at) desc
