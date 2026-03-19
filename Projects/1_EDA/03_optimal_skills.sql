/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/

SELECT
    COUNT(jpf.*) AS job_count,
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
    ROUND((LN(COUNT(jpf.*)) * MEDIAN(jpf.salary_year_avg))/1_000_000, 2) AS optimal_score

FROM job_postings_fact AS jpf

INNER JOIN  skills_job_dim AS sjd
ON  jpf.job_id = sjd.job_id

INNER JOIN  skills_dim AS sd
ON  sjd.skill_id = sd.skill_id

WHERE 
    jpf.job_work_from_home = True
AND jpf.job_title_short = 'Data Engineer'
AND jpf.salary_year_avg IS NOT NULL

GROUP BY sd.skills

HAVING COUNT(sjd.job_id)>= 100

ORDER BY optimal_score DESC

LIMIT 20;

/*
┌───────────┬────────────┬───────────────┬─────────────────┬───────────────┐
│ job_count │   skills   │ median_salary │ ln_demand_count │ optimal_score │
│   int64   │  varchar   │    double     │     double      │    double     │
├───────────┼────────────┼───────────────┼─────────────────┼───────────────┤
│       193 │ terraform  │      184000.0 │             5.3 │          0.97 │
│      1133 │ python     │      135000.0 │             7.0 │          0.95 │
│       783 │ aws        │      137320.0 │             6.7 │          0.91 │
│      1128 │ sql        │      130000.0 │             7.0 │          0.91 │
│       386 │ airflow    │      150000.0 │             6.0 │          0.89 │
│       503 │ spark      │      140000.0 │             6.2 │          0.87 │
│       438 │ snowflake  │      135500.0 │             6.1 │          0.82 │
│       292 │ kafka      │      145000.0 │             5.7 │          0.82 │
│       475 │ azure      │      128000.0 │             6.2 │          0.79 │
│       303 │ java       │      135000.0 │             5.7 │          0.77 │
│       247 │ scala      │      137290.0 │             5.5 │          0.76 │
│       208 │ git        │      140000.0 │             5.3 │          0.75 │
│       147 │ kubernetes │      150500.0 │             5.0 │          0.75 │
│       266 │ databricks │      132750.0 │             5.6 │          0.74 │
│       274 │ redshift   │      130000.0 │             5.6 │          0.73 │
│       196 │ gcp        │      136000.0 │             5.3 │          0.72 │
│       193 │ nosql      │      134415.0 │             5.3 │          0.71 │
│       198 │ hadoop     │      135000.0 │             5.3 │          0.71 │
│       152 │ pyspark    │      140000.0 │             5.0 │           0.7 │
│       136 │ mongodb    │      135750.0 │             4.9 │          0.67 │
├───────────┴────────────┴───────────────┴─────────────────┴───────────────┤
│ 20 rows                                                        5 columns │
└──────────────────────────────────────────────────────────────────────────┘

Key Insights:
1. Terraform, Python, AWS, SQL, Airflow, Spark, Snowflake, Kafka, Azure, Java, Scala, Git, Kubernetes, Databricks, Redshift, GCP, NoSQL, Hadoop, PySpark, and MongoDB are identified as the most optimal skills for data engineers in remote positions, balancing both demand and salary.
2. Terraform has the highest optimal score of 0.97, indicating that it offers a strong balance of demand and salary, despite being less common than some other skills.
3. Python, AWS, SQL, Airflow, and Spark also have high optimal scores, suggesting that they are valuable skills for data engineers to develop for remote positions.
4. The optimal score provides a more balanced view of skill value by considering both demand and salary, rather than just one or the other, making it a useful metric for data engineers looking to prioritize their skill development.
5. Overall, data engineers seeking remote positions should consider developing expertise in a combination of these high-demand and high-paying skills to maximize their career opportunities and earning potential in the remote job market.    

*/
