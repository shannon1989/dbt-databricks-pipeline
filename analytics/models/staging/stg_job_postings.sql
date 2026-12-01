{% set job_extensions_keywords = 
    ["No degree mentioned", "Paid time off", "Dental insurance", "Health insurance"]
%}

with source as (
    select *
    from {{ source('jobs', 'raw_job_postings') }}
    where error is not true
),

parsed as (
    select *,
        from_json(job_extensions_raw, 'array<string>') as job_extensions_array
    from source
),
--using Jinja template to generate multiply columns with their values; by using variables / loop / if statement
cleaned as (
    select job_id,
        job_title,
        trim(company_name) as company_name,
        job_location,
        regexp_replace(job_via, '^via', '') as job_via,
        job_posted_at,
        job_salary,
        job_schedule_type,
        job_work_from_home,
        search_time as search_at,
        search_date,
        search_term,
        search_location,
        {% for keyword in job_extensions_keywords -%} --statement: logic, loops
        array_contains(
            job_extensions_array,
            '{{keyword}}') AS has_{{keyword | lower | replace(' ', '_')-}}
        {{',' if not loop.last }} --expression: outputs a value
        {% endfor %}
    from parsed
)
select *
from cleaned;