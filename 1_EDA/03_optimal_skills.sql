/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/

--
SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary_LUKE,
    -- COUNT(jpf.*) "# of Job Listings",
    ROUND(LN(COUNT(jpf.*)),1) AS ln_demand_count,
    ROUND(((ROUND(MEDIAN(jpf.salary_year_avg),1)  * LN(COUNT(jpf.*)))/1000000),2) AS optimal_score,
    jpf.job_title_short,
    jpf.job_work_from_home
FROM 
    job_postings_fact jpf 
INNER JOIN skills_job_dim sjd 
    ON sjd.job_id = jpf.job_id
INNER JOIN skills_dim sd
    ON sd.skill_id = sjd.skill_id
WHERE 
    UPPER(jpf.job_title_short) = 'DATA ENGINEER' 
    AND jpf.job_work_from_home = 'TRUE'
    AND jpf.salary_year_avg IS NOT NULL
    -- AND sd.skillS IN ('rust','golang','terraform','spring')
GROUP BY 
    sd.skills,
    jpf.job_title_short,
    jpf.job_work_from_home
ORDER BY 
    optimal_score DESC,
    median_salary_LUKE DESC,
    sd.skills
LIMIT 25
;

-- using CTE
WITH X AS 
    (
    SELECT 
        jpf.job_id,
        jpf.company_id,
        jpf.job_title_short,
        jpf.job_work_from_home,
        jpf.salary_rate,
    FROM 
        job_postings_fact jpf 
    WHERE 
        UPPER(jpf.job_title_short) = 'DATA ENGINEER' 
        AND jpf.job_work_from_home = 'TRUE'
        -- AND jpf.salary_rate IS NOT NULL
        -- AND COALESCE(jpf.salary_hour_avg,jpf.salary_year_avg) IS NOT NULL
        AND jpf.salary_year_avg IS NOT NULL
    )
SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary_LUKE,
    -- COUNT(jpf.*) "# of Job Listings",
    ROUND(LN(COUNT(jpf.*)),1) AS ln_demand_count,
    ROUND(((ROUND(MEDIAN(jpf.salary_year_avg),1)  * LN(COUNT(jpf.*)))/1000000),2) AS optimal_score,
    jpf.job_title_short,
    jpf.job_work_from_home
FROM 
    job_postings_fact jpf 
JOIN X 
    ON X.job_id = jpf.job_id
    AND X.company_id = jpf.company_id
INNER JOIN skills_job_dim sjd 
    ON sjd.job_id = jpf.job_id
INNER JOIN skills_dim sd
    ON sd.skill_id = sjd.skill_id
WHERE 
    UPPER(jpf.job_title_short) = 'DATA ENGINEER' 
    AND jpf.job_work_from_home = 'TRUE'
    -- AND sd.skillS IN ('rust','golang','terraform','spring')
GROUP BY 
    sd.skills,
    jpf.job_title_short,
    jpf.job_work_from_home
ORDER BY 
    optimal_score DESC,
    median_salary_LUKE DESC,
    sd.skills
LIMIT 25
;

/*
│   skills   │ median_salary_LUKE │ ln_demand_count │ optimal_score │ job_title_short │ job_work_from_home │
│  varchar   │       double       │     double      │    double     │     varchar     │      boolean       │
├────────────┼────────────────────┼─────────────────┼───────────────┼─────────────────┼────────────────────┤
│ terraform  │           184000.0 │             5.3 │          0.97 │ Data Engineer   │ true               │
│ python     │           135000.0 │             7.0 │          0.95 │ Data Engineer   │ true               │
│ aws        │           137320.0 │             6.7 │          0.91 │ Data Engineer   │ true               │
│ sql        │           130000.0 │             7.0 │          0.91 │ Data Engineer   │ true               │
│ airflow    │           150000.0 │             6.0 │          0.89 │ Data Engineer   │ true               │
│ spark      │           140000.0 │             6.2 │          0.87 │ Data Engineer   │ true               │
│ kafka      │           145000.0 │             5.7 │          0.82 │ Data Engineer   │ true               │
│ snowflake  │           135500.0 │             6.1 │          0.82 │ Data Engineer   │ true               │
│ azure      │           128000.0 │             6.2 │          0.79 │ Data Engineer   │ true               │
│ java       │           135000.0 │             5.7 │          0.77 │ Data Engineer   │ true               │
│ scala      │           137290.0 │             5.5 │          0.76 │ Data Engineer   │ true               │
│ kubernetes │           150500.0 │             5.0 │          0.75 │ Data Engineer   │ true               │
│ git        │           140000.0 │             5.3 │          0.75 │ Data Engineer   │ true               │
│ databricks │           132750.0 │             5.6 │          0.74 │ Data Engineer   │ true               │
│ redshift   │           130000.0 │             5.6 │          0.73 │ Data Engineer   │ true               │
│ gcp        │           136000.0 │             5.3 │          0.72 │ Data Engineer   │ true               │
│ hadoop     │           135000.0 │             5.3 │          0.71 │ Data Engineer   │ true               │
│ nosql      │           134415.0 │             5.3 │          0.71 │ Data Engineer   │ true               │
│ pyspark    │           140000.0 │             5.0 │           0.7 │ Data Engineer   │ true               │
│ golang     │           184000.0 │             3.7 │          0.67 │ Data Engineer   │ true               │
│ mongodb    │           135750.0 │             4.9 │          0.67 │ Data Engineer   │ true               │
│ docker     │           135000.0 │             5.0 │          0.67 │ Data Engineer   │ true               │
│ rust       │           210000.0 │             3.1 │          0.66 │ Data Engineer   │ true               │
│ go         │           140000.0 │             4.7 │          0.66 │ Data Engineer   │ true               │
│ r          │           134775.0 │             4.9 │          0.66 │ Data Engineer   │ true               │
└────────────┴────────────────────┴─────────────────┴───────────────┴─────────────────┴────────────────────┘
*/