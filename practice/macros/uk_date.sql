{#- Reads text such as 31/12/2026 as a date. Each database has its own way of doing this. -#}
{% macro uk_date(text) -%}
    {{ return(adapter.dispatch('uk_date')(text)) }}
{%- endmacro %}

{% macro default__uk_date(text) -%}
    to_date({{ text }}, 'DD/MM/YYYY')
{%- endmacro %}

{% macro duckdb__uk_date(text) -%}
    cast(strptime({{ text }}, '%d/%m/%Y') as date)
{%- endmacro %}
