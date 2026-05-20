select 
distinct(user_id) as user_id,
item_id as item_id,
purchased
from {{source('jaffle_shop', 'dim')}}