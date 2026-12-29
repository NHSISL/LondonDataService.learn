with delivered as (
    select * from {{ source('vetbase', 'vetbase_weights') }}
    where delivery_day <= {{ var('practice_day') }}
)

select
    weight_no,
    pet_no,
    weight_grams,
    {{ uk_date('weight_date') }} as weighed_on,
    delivery_day < max(delivery_day) over () as is_missing_from_latest_list,
    delivery_day,
    row_number() over (
        partition by weight_no
        order by delivery_day desc
    ) = 1 as is_latest
from delivered
