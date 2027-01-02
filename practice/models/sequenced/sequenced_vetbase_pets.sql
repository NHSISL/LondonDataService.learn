with delivered as (
    select * from {{ source('vetbase', 'vetbase_pets') }}
    where delivery_day <= {{ var('practice_day') }}
)

select
    pet_no,
    pet_name,
    species_code,
    {{ uk_date("'01/' || born") }} as born_month,
    test_flag = 'Y' as is_test,
    delivery_day < max(delivery_day) over () as is_missing_from_latest_list,
    delivery_day,
    row_number() over (
        partition by pet_no
        order by delivery_day desc
    ) = 1 as is_latest
from delivered
