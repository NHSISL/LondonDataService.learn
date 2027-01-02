select
    visit_ref,
    animal_ref,
    visit_at,
    reason,
    outcome = 'attended' as is_attended,
    is_deleted,
    delivery_day,
    row_number() over (
        partition by visit_ref
        order by changed_at desc, delivery_day desc
    ) = 1 as is_latest
from {{ source('pawtrack', 'pawtrack_visits') }}
where delivery_day <= {{ var('practice_day') }}
