/*
Question: What are the most in-demand skills for data engineers?
- Join job postings to inner join table similar to query 2
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job market,
    providing insights into the most valuable skills for data engineers seeking remote work
*/

SELECT
    COUNT(jpf.*) AS job_count,
    sd.skills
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
    jpf.job_work_from_home = 'Yes' 
AND 
    jpf.job_title_short = 'Data Engineer'
GROUP BY 
    sd.skills
ORDER BY
    job_count DESC
LIMIT 10;

/*
┌───────────┬────────────┐
│ job_count │   skills   │
│   int64   │  varchar   │
├───────────┼────────────┤
│     29221 │ sql        │
│     28776 │ python     │
│     17823 │ aws        │
│     14143 │ azure      │
│     12799 │ spark      │
│      9996 │ airflow    │
│      8639 │ snowflake  │
│      8183 │ databricks │
│      7267 │ java       │
│      6446 │ gcp        │
├───────────┴────────────┤
│ 10 rows      2 columns │
└────────────────────────┘

Key Insights:
1. SQL is the most in-demand skill for data engineers in remote job postings, with 29,221 job postings requiring it.
2. Python is the second most in-demand skill, with 28,776 job postings requiring it.
3. Cloud platforms such as AWS, Azure, and GCP are also highly sought after, indicating the importance of cloud computing skills for data engineers.        
4. Big data technologies like Spark and Databricks are in high demand, suggesting that experience with big data processing is valuable for data engineers.
5. Workflow orchestration tools like Airflow are also popular, indicating that data engineers need to be proficient in managing and automating data pipelines.
6. Snowflake, a cloud-based data warehouse platform, is also a sought-after skill, highlighting the importance of data warehousing knowledge for data engineers.
7. Java is also a commonly required skill, suggesting that data engineers may need to have programming skills beyond Python, especially for certain types of data engineering tasks.
8. Overall, the demand for these skills indicates that data engineers need to have a strong foundation in programming, cloud computing, big data technologies, and data warehousing to be competitive in the remote job market.
*/

