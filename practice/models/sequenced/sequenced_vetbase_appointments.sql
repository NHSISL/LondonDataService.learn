with delivered as (
    select * from {{ source('vetbase', 'vetbase_appointments') }}
    where delivery_day <= {{ var('practice_day') }}
)

select
    appt_no,
    pet_no,
    cast(cast({{ uk_date('appt_date') }} as varchar) || ' ' || appt_time || ':00' as timestamp) as visit_at,
    reason_text,
    did_not_attend = 'N' as is_attended,
    delivery_day < max(delivery_day) over () as is_missing_from_latest_list,
    delivery_day,
    row_number() over (
        partition by appt_no
        order by delivery_day desc
    ) = 1 as is_latest
from delivered
