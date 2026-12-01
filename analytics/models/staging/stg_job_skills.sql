WITH source AS (
    SELECT * FROM {{ source('jobs', 'raw_job_skills')}}
),

cleaned AS (
    SELECT job_id,
    skill_id,
    TRIM(skill_keyword) as skill_keyword
    FROM source
)

select * from cleaned