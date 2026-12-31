select
  u.age_bucket,
  sum(a.revenue) as total_revenue
from users u
inner join ad_impressions a
on a.user_id=u.user_id
group by u.age_bucket
having u.age_bucket is not null
order by sum(a.revenue) desc
