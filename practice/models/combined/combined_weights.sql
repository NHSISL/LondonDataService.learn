select * from {{ ref('transformed_pawtrack_weights') }}
union all
select * from {{ ref('transformed_vetbase_weights') }}
