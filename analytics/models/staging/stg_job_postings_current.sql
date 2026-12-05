{{ config(materialized = 'ephemeral') }}

select *
 from {{ ref('stg_job_postings') }} 
where search_date <= CAST('{{ var('as_of', run_started_at)}}' AS DATE)
qualify row_number() over (partition by job_id order by search_at desc) = 1