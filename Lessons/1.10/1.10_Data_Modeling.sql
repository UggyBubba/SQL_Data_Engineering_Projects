SELECT 
    job_id,
    job_title_short,
    salary_year_avg,
    company_id
FROM 
    job_postings_fact
WHERE
    salary_year_avg IS NOT NULL
ORDER BY 
    -- job_title_short,
    salary_year_avg DESC
LIMIT 10
;

SELECT 
    job_title_short,
    MAX(salary_year_avg)
    ,AVG(salary_year_avg)
FROM 
    job_postings_fact
GROUP BY 
    job_title_short
ORDER BY 
    job_title_short
;

SELECT * FROM information_schema.tables WHERE UPPER(table_catalog) LIKE '%DATA%';

DESCRIBE job_postings_fact;