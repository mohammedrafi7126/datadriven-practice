select 
  e.employee_id,
  e.emp_name,
  e.department,
  u.email,
  u.account_status
from employees e
inner join users u
on e.user_id=u.user_id
