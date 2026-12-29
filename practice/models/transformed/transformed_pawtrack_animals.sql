select
    'pawprint-' || animal_ref as animal_id,
    'pawprint' as clinic,
    name,
    species as source_species_code,
    born_month,
    is_test
from {{ ref('sequenced_pawtrack_animals') }}
where is_latest and not is_deleted
