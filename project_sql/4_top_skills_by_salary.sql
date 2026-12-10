/*
Inquire: What are the top skills based on salary paid?
- Attention to the average salary connected to each skill for data analyst
- Focuses on roles with definied salaries
- Reason? reveals how every skills impact the salary for Data Analysis
🧑‍🔬identify the most rewarding skills
*/

SELECT 
    skills_dim.skills,
    ROUND(AVG(salary_year_avg)) AS average_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = True AND
    salary_year_avg IS NOT NULL
GROUP BY
    skills_dim.skills
ORDER BY
    average_salary DESC
LIMIT 20