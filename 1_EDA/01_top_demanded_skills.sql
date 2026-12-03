/*
Question: What are the most in-demand skills for data engineers?
- Join job postings to inner join table similar to query 2
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job market,
    providing insights into the most valuable skills for data engineers seeking remote work
*/

SELECT
    COUNT(*) "# of Job Listings",
    sd.skills,
    jpf.job_title_short,
    jpf.job_work_from_home
FROM 
    job_postings_fact jpf 
INNER JOIN skills_job_dim sjd 
    ON sjd.job_id = jpf.job_id
LEFT JOIN skills_dim sd
    ON sd.skill_id = sjd.skill_id
WHERE 
    UPPER(jpf.job_title_short) = 'DATA ENGINEER' 
    AND jpf.job_work_from_home = 'TRUE'
GROUP BY 
    sd.skills,
    jpf.job_title_short,
    jpf.job_work_from_home
ORDER BY 
    COUNT(*) DESC,
    sd.skills
LIMIT 10
;

/*
┌───────────────────┬────────────┬─────────────────┬────────────────────┐
│ # of Job Listings │   skills   │ job_title_short │ job_work_from_home │
│       int64       │  varchar   │     varchar     │      boolean       │
├───────────────────┼────────────┼─────────────────┼────────────────────┤
│             29221 │ sql        │ Data Engineer   │ true               │
│             28776 │ python     │ Data Engineer   │ true               │
│             17823 │ aws        │ Data Engineer   │ true               │
│             14143 │ azure      │ Data Engineer   │ true               │
│             12799 │ spark      │ Data Engineer   │ true               │
│              9996 │ airflow    │ Data Engineer   │ true               │
│              8639 │ snowflake  │ Data Engineer   │ true               │
│              8183 │ databricks │ Data Engineer   │ true               │
│              7267 │ java       │ Data Engineer   │ true               │
│              6446 │ gcp        │ Data Engineer   │ true               │
└───────────────────┴────────────┴─────────────────┴────────────────────┘
*/