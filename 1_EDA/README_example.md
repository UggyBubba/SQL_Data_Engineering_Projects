# HEADING 1
## HEADING 2
### HEADING 3

Normal Text  
**Bold Text**  
*Italics Text*  
'This is code'  

- Bullet 1
- Bullet 2

1. number 1
2. number 2

[Link Text](https://google.com)
![Project 1 OVERVIEW](../Images/1_1_Project1_EDA.png)

```sql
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
```

[Markdown cheat sheet] https://markdownguide.org/cheat-sheet