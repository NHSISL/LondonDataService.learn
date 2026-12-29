select
    'riverside-' || appt_no as visit_id,
    'riverside-' || pet_no as animal_id,
    visit_at,
    reason_text as reason,
    is_attended
from {{ ref('sequenced_vetbase_appointments') }}
where is_latest and not is_missing_from_latest_list
