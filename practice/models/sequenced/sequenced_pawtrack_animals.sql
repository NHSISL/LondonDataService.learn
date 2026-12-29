select
    animal_ref,
    name,
    species,
    cast(birth_month || '-01' as date) as born_month,
    is_test,
    is_deleted,
    delivery_day,
    row_number() over (
        partition by animal_ref
        order by changed_at desc, delivery_day desc
    ) = 1 as is_latest
from {{ source('pawtrack', 'pawtrack_animals') }}
where delivery_day <= {{ var('practice_day') }}
