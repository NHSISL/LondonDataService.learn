{#- Fails with every row that is missing or unexpected on the current practice day. -#}
{% test matches_expected(model, expected, columns) %}
{%- set column_list = columns | join(', ') %}
with actual_rows as (
    select {{ column_list }} from {{ model }}
),

expected_rows as (
    select {{ column_list }}
    from {{ expected }}
    where {{ var('practice_day') }} between first_day and last_day
),

missing_rows as (
    select * from expected_rows
    except
    select * from actual_rows
),

unexpected_rows as (
    select * from actual_rows
    except
    select * from expected_rows
)

select 'missing' as problem, missing_rows.* from missing_rows
union all
select 'unexpected' as problem, unexpected_rows.* from unexpected_rows
{% endtest %}
