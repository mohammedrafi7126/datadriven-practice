select
  reply_to as recipent_id,
  msg_type,
  count(*)
from chat_msgs
where reply_to is not null and msg_type not in  ('text' , 'image')
group by reply_to,msg_type
order by recipent_id
