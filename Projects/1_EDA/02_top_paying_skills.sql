/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/


SELECT
    COUNT(jpf.*) AS job_count,
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary
FROM 
    job_postings_fact AS jpf
INNER JOIN 
    skills_job_dim AS sjd
ON 
    jpf.job_id = sjd.job_id
INNER JOIN 
    skills_dim AS sd
ON 
    sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_work_from_home = True
AND 
    jpf.job_title_short = 'Data Engineer'
AND 
    jpf.salary_year_avg IS NOT NULL
GROUP BY 
    sd.skills
HAVING
    COUNT(sd.skills)>= 100
ORDER BY
    median_salary DESC
LIMIT 20;

/*
┌───────────┬────────────┬───────────────┐
│ job_count │   skills   │ median_salary │
│   int64   │  varchar   │    double     │
├───────────┼────────────┼───────────────┤
│       193 │ terraform  │      184000.0 │
│       147 │ kubernetes │      150500.0 │
│       386 │ airflow    │      150000.0 │
│       292 │ kafka      │      145000.0 │
│       152 │ pyspark    │      140000.0 │
│       113 │ go         │      140000.0 │
│       208 │ git        │      140000.0 │
│       503 │ spark      │      140000.0 │
│       783 │ aws        │      137320.0 │
│       247 │ scala      │      137290.0 │
│       196 │ gcp        │      136000.0 │
│       136 │ mongodb    │      135750.0 │
│       438 │ snowflake  │      135500.0 │
│       123 │ bigquery   │      135000.0 │
│       198 │ hadoop     │      135000.0 │
│       303 │ java       │      135000.0 │
│      1133 │ python     │      135000.0 │
│       127 │ github     │      135000.0 │
│       144 │ docker     │      135000.0 │
│       133 │ r          │      134775.0 │
├───────────┴────────────┴───────────────┤
│ 20 rows                      3 columns │
└────────────────────────────────────────┘

Key Insights:
1. Terraform is the highest-paying skill for data engineers in remote positions, with a median salary of $184,000, although it is less common with only 193 job postings requiring it.
2. Kubernetes and Airflow are also among the top-paying skills, with median salaries of $150,500 and $150,000 respectively, indicating that expertise in container orchestration and workflow management is highly valued.
3. Kafka, Pyspark, Go, Git, Spark, AWS, Scala, GCP, MongoDB, Snowflake, BigQuery, Hadoop, Java, Python, GitHub, Docker, and R are also high-paying skills, with median salaries ranging from $134,775 to $145,000, suggesting that a wide range of technical skills can command high salaries for data engineers.
4. Python is the most common skill among the high-paying skills, with 1,133 job postings requiring it, indicating that proficiency in Python is essential for data engineers seeking high-paying remote positions.
5. Overall, while some of the highest-paying skills may be less common, there are several widely used skills that also offer high median salaries, suggesting that data engineers can achieve competitive compensation by developing expertise in both high-paying and in-demand skills.
*/




