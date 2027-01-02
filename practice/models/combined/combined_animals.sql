with all_animals as (
    select * from {{ ref('transformed_pawtrack_animals') }}
    union all
    select * from {{ ref('transformed_vetbase_animals') }}
)

select
    all_animals.animal_id,
    all_animals.clinic,
    all_animals.name,
    coalesce(species_codes.species, 'unknown') as species,
    all_animals.born_month,
    all_animals.is_test
from all_animals
left join {{ ref('species_codes') }} as species_codes
    on all_animals.clinic = species_codes.clinic
    and all_animals.source_species_code = species_codes.source_code
