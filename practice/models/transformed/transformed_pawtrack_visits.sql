select
    'pawprint-' || visit_ref as visit_id,
    'pawprint-' || animal_ref as animal_id,
    visit_at,
    reason,
    is_attended
from {{ ref('sequenced_pawtrack_visits') }}
where is_latest and not is_deleted
