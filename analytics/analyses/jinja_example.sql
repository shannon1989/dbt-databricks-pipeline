-- dbt will not build the this model for analyses, used for ad-hoc analyses
-- create dynamic queries via Jinja templating language
-- Jinja is a templating language, a programing language like python, has （for / if / filter） statement
{%- set roles = ['data analyst', 'data engineer', 'data scientist']%}
{% for role in roles -%}
select
    search_term,
    count(*) as postings
from {{ ref('stg_job_postings') }}
where search_term = '{{ role | title }}'
group by search_term
{{ "UNION ALL" if not loop.last}}
{% endfor -%}

-- {{ 'data engineer' | upper | replace("ENGINEER", "engineering")}}