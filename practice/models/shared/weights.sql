-- The join leaves out test animals, and animals the clinic has never told us about.
select
    weights.weight_id,
    weights.animal_id,
    weights.weight_kg,
    weights.weighed_on
from {{ ref('combined_weights') }} as weights
inner join {{ ref('animals') }} as animals
    on weights.animal_id = animals.animal_id
