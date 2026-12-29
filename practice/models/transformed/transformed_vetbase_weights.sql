select
    'riverside-' || weight_no as weight_id,
    'riverside-' || pet_no as animal_id,
    cast(weight_grams / 1000.0 as decimal(6,2)) as weight_kg,
    weighed_on
from {{ ref('sequenced_vetbase_weights') }}
where is_latest and not is_missing_from_latest_list
