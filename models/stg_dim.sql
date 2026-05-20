select
    user_id,
    city_name as city
from {{ source('jaffle_shop', 'Event') }}
qualify row_number() over (
    partition by user_id
    order by
        case when city_name is not null then 0 else 1 end,
        event_ts desc
) = 1