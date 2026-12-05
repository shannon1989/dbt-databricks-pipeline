{{ config(severity = 'warn') }}
--singular test
select
  company_name,
  job_id,
  search_term,
  job_title,
  salary_min,
  salary_max
from
  dev.marts.fct_job_postings
where
  salary_period = 'year'
  and salary_max >= 1000000
  and salary_currency = 'USD'