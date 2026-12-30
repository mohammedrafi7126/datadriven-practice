with CTE_first as(
  select 
    svc_name,
    sum(case when year(d.deploy_at) = 2025 then 1 else 0 end) as deployments_2025,
    sum(case when year(d.deploy_at)= 2026 then 1 else 0 end) as deployments_2026
  from deploy_logs d
  where year(deploy_at) in (2025,2026)
  group by svc_name
)  

select top 1
  f.svc_name,
  deployments_2026-deployments_2025 as deploy_growth
from CTE_first as f
inner join svc_health h
on   f.svc_name=h.svc_name
order by deploy_growth desc
