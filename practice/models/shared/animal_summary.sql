-- Visits and weights are each reduced to one row for each animal before they are joined.
-- Joining them first would repeat every visit for every weight.
with visit_counts as (
    select
        animal_id,
        count(*) as attended_visits
    from {{ ref('visits') }}
    where is_attended
    group by animal_id
),

ranked_weights as (
    select
        animal_id,
        weight_kg,
        weighed_on,
        row_number() over (
            partition by animal_id
            order by weighed_on desc, weight_id desc
        ) as newest_first
    from {{ ref('weights') }}
)

select
    animals.animal_id,
    animals.name,
    animals.species,
    cast(coalesce(visit_counts.attended_visits, 0) as integer) as attended_visits,
    ranked_weights.weight_kg as latest_weight_kg,
    ranked_weights.weighed_on as latest_weighed_on
from {{ ref('animals') }} as animals
left join visit_counts
    on animals.animal_id = visit_counts.animal_id
left join ranked_weights
    on animals.animal_id = ranked_weights.animal_id
    and ranked_weights.newest_first = 1
