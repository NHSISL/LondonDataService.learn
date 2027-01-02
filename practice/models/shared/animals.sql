select
    animal_id,
    clinic,
    name,
    species,
    born_month
from {{ ref('combined_animals') }}
where not is_test
