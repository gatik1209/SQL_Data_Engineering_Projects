--STEP 2: Load data into the data warehouse tables

SELECT 'Loading data into company_dim' AS Info;

INSERT INTO company_dim (company_id, name)
SELECT company_id, name
FROM read_csv('https://storage.googleapis.com/sql_de/company_dim.csv',AUTO_DETECT = TRUE);

Select 'Loading data into skills_dim' AS Info;
INSERT INTO skills_dim (skill_id, skills, type)
SELECT skill_id, skills, type
FROM read_csv('https://storage.googleapis.com/sql_de/skills_dim.csv',AUTO_DETECT = TRUE);   

Select 'Loading data into job_postings_fact' AS Info;
INSERT INTO job_postings_fact (
    job_id, company_id, job_title, job_title_short, 
    job_location, job_via, job_schedule_type, job_work_from_home, 
    search_location, job_posted_date, job_no_degree_mention, job_health_insurance, 
    job_country, salary_rate, salary_hour_avg, salary_year_avg)
SELECT 
    job_id, company_id, job_title, job_title_short,
    job_location, job_via, job_schedule_type, job_work_from_home,           
    search_location, job_posted_date, job_no_degree_mention, job_health_insurance,
    job_country, salary_rate, salary_hour_avg, salary_year_avg
FROM read_csv('https://storage.googleapis.com/sql_de/job_postings_fact.csv',AUTO_DETECT = TRUE);

Select 'Loading data into skills_job_dim' AS Info;
INSERT INTO skills_job_dim (skill_id, job_id)
SELECT skill_id, job_id
FROM read_csv('https://storage.googleapis.com/sql_de/skills_job_dim.csv',AUTO_DETECT = TRUE);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'main';    

SELECT 'company_dim' AS table_name, COUNT(*) AS record_count FROM company_dim
UNION ALL 
SELECT 'skills_dim', COUNT(*) FROM skills_dim
UNION ALL 
SELECT 'job_postings_fact', COUNT(*) FROM job_postings_fact
UNION ALL 
SELECT 'skills_job_dim', COUNT(*) FROM skills_job_dim;  
