with customer as(
    select * from {{ ref('stg_dim') }}
),
purchase as(
    select * from {{ ref('stg_customers') }}
),
final as(
    select customer.user_id,
           customer.city,
           purchase.item_id,
           purchase.purchased
    from customer left join purchase using (user_id)
)
select * from final