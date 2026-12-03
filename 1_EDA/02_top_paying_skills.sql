/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/

-- I thought we were suppose to combine salary_year_avg and salary_hour_avg and find median
-- Was going to use this in a CTE
SELECT 
    jpf.job_id,
    jpf.company_id,
    jpf.job_title_short,
    jpf.job_work_from_home,
    jpf.salary_rate,
    CASE 
        WHEN jpf.salary_rate = 'year'
        THEN jpf.salary_year_avg
        WHEN jpf.salary_rate = 'hour'
        THEN jpf.salary_hour_avg*8*5*52
    END AS Avg_Salary
FROM 
    job_postings_fact jpf 
WHERE 
    UPPER(jpf.job_title_short) = 'DATA ENGINEER' 
    AND jpf.job_work_from_home = 'TRUE'
    AND jpf.salary_rate IS NOT NULL
    AND COALESCE(jpf.salary_hour_avg,jpf.salary_year_avg) IS NOT NULL
ORDER BY 
    Avg_Salary DESC
;

-- count of skills from skill library
SELECT 
    COUNT(*),
    sd.skills
FROM 
    skills_dim sd
JOIN skills_job_dim sjd 
    ON sjd.skill_id = sd.skill_id
GROUP BY 
    sd.skills
ORDER BY 
    COUNT(*) DESC
;

-- Luke's solution
SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS skill_count
    -- ROUND(MEDIAN(COALESCE(jpf.salary_year_avg,jpf.salary_hour_avg*8*5*52)), 0) AS "Median Salary",
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True 
    -- AND sd.skillS = 'rust'
GROUP BY
    sd.skills
HAVING
    COUNT(sd.skills) >= 100
ORDER BY
    median_salary DESC
    -- COUNT(jpf.*) DESC
LIMIT 25;

--
SELECT
    sd.skills,
    ROUND(MEDIAN(COALESCE(jpf.salary_year_avg,jpf.salary_hour_avg*8*5*52)), 0) AS "Median Salary (year & hour)",
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) "# of Job Listings",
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
    -- AND sd.skillS = 'rust'
GROUP BY 
    sd.skills,
    jpf.job_title_short,
    jpf.job_work_from_home
ORDER BY 
    -- ROUND(MEDIAN(COALESCE(jpf.salary_year_avg,jpf.salary_hour_avg*8*5*52)), 0) DESC,
    median_salary DESC,
    sd.skills
LIMIT 25
;

/*
┌───────────┬─────────────────────────────┬───────────────┬───────────────────┬─────────────────┬────────────────────┐
│  skills   │ Median Salary (year & hour) │ median_salary │ # of Job Listings │ job_title_short │ job_work_from_home │
│  varchar  │           double            │    double     │       int64       │     varchar     │      boolean       │
├───────────┼─────────────────────────────┼───────────────┼───────────────────┼─────────────────┼────────────────────┤
│ rust      │                    200000.0 │      210000.0 │               232 │ Data Engineer   │ true               │
│ sheets    │                    136050.0 │      196698.0 │                98 │ Data Engineer   │ true               │
│ solidity  │                    166250.0 │      192500.0 │                45 │ Data Engineer   │ true               │
│ golang    │                     72800.0 │      184000.0 │               912 │ Data Engineer   │ true               │
│ terraform │                    156000.0 │      184000.0 │              3248 │ Data Engineer   │ true               │
│ next.js   │                    180000.0 │      180000.0 │                19 │ Data Engineer   │ true               │
│ ggplot2   │                    162500.0 │      176250.0 │                15 │ Data Engineer   │ true               │
│ spring    │                    140400.0 │      175500.0 │               364 │ Data Engineer   │ true               │
│ erlang    │                    172500.0 │      172500.0 │                 9 │ Data Engineer   │ true               │
│ haskell   │                    172500.0 │      172500.0 │                17 │ Data Engineer   │ true               │
│ ocaml     │                    172500.0 │      172500.0 │                 1 │ Data Engineer   │ true               │
│ neo4j     │                    171238.0 │      170000.0 │               277 │ Data Engineer   │ true               │
│ gdpr      │                    155000.0 │      169616.0 │               582 │ Data Engineer   │ true               │
│ zoom      │                    156000.0 │      168438.0 │               127 │ Data Engineer   │ true               │
│ graphql   │                    155000.0 │      167500.0 │               445 │ Data Engineer   │ true               │
│ plotly    │                    135200.0 │      162500.0 │                61 │ Data Engineer   │ true               │
│ mongo     │                    156000.0 │      162250.0 │               265 │ Data Engineer   │ true               │
│ centos    │                    159350.0 │      159350.0 │                31 │ Data Engineer   │ true               │
│ fastapi   │                    136240.0 │      157500.0 │               204 │ Data Engineer   │ true               │
│ mxnet     │                    157500.0 │      157500.0 │                 5 │ Data Engineer   │ true               │
│ drupal    │                    156000.0 │      156000.0 │                 9 │ Data Engineer   │ true               │
│ vue       │                    141606.0 │      156000.0 │                71 │ Data Engineer   │ true               │
│ bitbucket │                    145600.0 │      155000.0 │               478 │ Data Engineer   │ true               │
│ django    │                    155000.0 │      155000.0 │               265 │ Data Engineer   │ true               │
│ elixir    │                    155000.0 │      155000.0 │                37 │ Data Engineer   │ true               │
└───────────┴─────────────────────────────┴───────────────┴───────────────────┴─────────────────┴────────────────────┘
*/