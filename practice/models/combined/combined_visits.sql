select * from {{ ref('transformed_pawtrack_visits') }}
union all
select * from {{ ref('transformed_vetbase_visits') }}
