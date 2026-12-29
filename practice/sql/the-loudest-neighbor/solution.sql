with CTE_first as(
select
  nspace,
  pod_name,
  min(mem_used) mem_used
from k8s_pods
group by nspace
)
select * from CTE_first
