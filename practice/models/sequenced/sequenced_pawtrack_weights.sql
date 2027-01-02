select
    weight_ref,
    animal_ref,
    weight_kg,
    weighed_on,
    is_deleted,
    delivery_day,
    row_number() over (
        partition by weight_ref
        order by changed_at desc, delivery_day desc
    ) = 1 as is_latest
from {{ source('pawtrack', 'pawtrack_weights') }}
where delivery_day <= {{ var('practice_day') }}
