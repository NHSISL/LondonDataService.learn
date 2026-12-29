select
    'pawprint-' || weight_ref as weight_id,
    'pawprint-' || animal_ref as animal_id,
    weight_kg,
    weighed_on
from {{ ref('sequenced_pawtrack_weights') }}
where is_latest and not is_deleted
