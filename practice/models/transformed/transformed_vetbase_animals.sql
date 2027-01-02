select
    'riverside-' || pet_no as animal_id,
    'riverside' as clinic,
    pet_name as name,
    species_code as source_species_code,
    born_month,
    is_test
from {{ ref('sequenced_vetbase_pets') }}
where is_latest and not is_missing_from_latest_list
