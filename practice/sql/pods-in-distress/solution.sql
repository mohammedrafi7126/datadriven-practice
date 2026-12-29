with CTE_cal as(
select
  pod_id,
  nspace,
  status
from k8s_pods
where status in ('Error','CrashLoopBackOff')
),
CTE_res as(
select
  nspace,
  status,
  count(*) over(partition by nspace) as failing_pods
from CTE_cal
)
select 
  nspace,
  failing_pods
from CTE_res
where failing_pods>12
group by nspace
