with CTE_first as (
 select 
   metric_value as benchmark_value,
   dense_rank() over(  order by  metric_value desc) as rank
from employee_metrics
 )
 
 select 
   benchmark_value
 from CTE_first
 where rank<= 5
 group by rank
