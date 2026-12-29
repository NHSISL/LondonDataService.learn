-- The join leaves out test animals, and animals the clinic has never told us about.
select
    visits.visit_id,
    visits.animal_id,
    visits.visit_at,
    visits.reason,
    visits.is_attended
from {{ ref('combined_visits') }} as visits
inner join {{ ref('animals') }} as animals
    on visits.animal_id = animals.animal_id
