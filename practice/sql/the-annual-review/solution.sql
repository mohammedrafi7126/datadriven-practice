with CTE_first as(
  select 
    department,
    fiscal_year,
    avg(metric_value) as avg_metric_value
  from employee_metrics
  group by department,fiscal_year
  order by department and fiscal_year asc
)

select *from CTE_first
