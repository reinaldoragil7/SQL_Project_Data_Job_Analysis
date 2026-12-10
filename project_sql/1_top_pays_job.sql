/*
Inquire: What are the top-paying jobs in Data Analyst?
- Identify the top 10 highest-paying (remotely available)
- Focuses on job postings with salaries (Null not considered)
- Reason? present the information of highest opportunity for Data Analyst
*/

SELECT
    job_posted_date,
    job_title,
    job_location,
    job_via,
    job_schedule_type,
    salary_year_avg,
    company_dim.name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = True AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;