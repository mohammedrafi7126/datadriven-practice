with CTE_first as (
select
  token_id,
  owner_id,
  scope,
  status,
  issued,
  expires,
  last_used,
  requests,
  row_number() over(partition by owner_id order by last_used desc,token_id asc) as rn
from api_tokens
)

select 
  token_id,
  owner_id,
  scope,
  status,
  issued,
  expires,
  last_used,
  requests,
  rn
  from CTE_first
  where rn=1
  order by owner_id asc
