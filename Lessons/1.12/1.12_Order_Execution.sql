/*
Find the top 10 companies for posting jobs
They must have >3000 postings
Limit to US only
*/

-- EXPLAIN -- Only Explains, does not run
-- EXPLAIN ANALYZE -- Explains and executes
SELECT 
    COUNT(*) as "# of job postings",
    cd.name || ' (' || jps.company_id || ')' AS "Company name + ID",
    jps.job_country
FROM
    job_postings_fact jps
LEFT JOIN company_dim cd 
    ON cd.company_id = jps.company_id 
WHERE 
    UPPER(jps.job_country) LIKE '%UNITED STAT%'
GROUP BY 
    jps.company_id,
    cd.name,
    jps.job_country
HAVING 
    COUNT(*) > 3000
ORDER BY 
    COUNT(*) DESC
LIMIT 10
;

--
SELECT * FROM information_schema.tables;

-- 
select 8;