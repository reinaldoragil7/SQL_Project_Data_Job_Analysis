# Introduction
📊 Explore insights into the data analytics job market! Centered on Data Analyst roles, this project examines 💰 the highest-paying roles, 🔥 the most in-demand skills, and 📈 the sweet spot where strong market demand aligns with high salaries.

🔍 Looking for the SQL queries? Explore them here: [project_sql folder](/project_sql/)

## Background
Motivated by the goal of navigating the Data Analyst job market more strategically, this project was created to uncover the top-paid jobs and in-demand skills, making it easier for job seekers to target high-value opportunities.

The dataset originates from [Luke Barousse's dataset](https://drive.google.com/drive/folders/1egWenKd_r3LRpdCf4SsqTeFZ1ZdY3DNx) and contains rich details on job titles, salaries, locations, and required technical skills.

### Key inquiries explored through my SQL queries:
- What are the top-paying jobs in Data Analyst?
- What skills are required for the top-paying jobs in Data Analyst?
- What skills are the most in-demand for Data Analyst?
- What are the top skills based on salary paid?
- What are the most optimal skills to learn (high-demand and high-paying)?

# Tools
To explore the Data Analyst job market in depth, I relied on the following core tools:

- **SQL:** Served as the foundation of the analysis, enabling me to query the dataset and uncover actionable insights.
- **PostgreSQL:** Used as the relational database management system to store, organize, and handle the job posting records.
- **Visual Studio Code:** My primary workspace for connecting to the database, writing, and executing SQL queries.
- **Git & GitHub:** Used for version control and publishing my SQL scripts and findings, keeping the project organized and accessible.

# The Analysis
Each query in this project was designed to examine a distinct dimension of the Data Analyst job market. Below is a breakdown of how I approached each inquiry:

### 1. Top-Paying Data Analyst Jobs
To identify the top-paid roles, I filtered Data Analyst postings by average yearly salary and narrowing the focus to remote job. This query highlights top-earning opportunities across the field.

```sql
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
```
The following insights highlight the top-paying Data Analyst opportunities in 2023:
- **Leadership & Specialization Premium:** 6 out of the top 10 roles carry director or principal-level titles or specialized domain focus, signaling that higher paying typically comes with broader scope, leadership responsibility, or niche expertise.
- **Competition for Senior & Domain Talent:** Established organizations across tech, telecom, healthcare, and autonomous mobility compete for experienced or specialized analytics talent with compensation ranging from $189,000 to $336,500 for full-time, remote-friendly roles.
- **Multi-Channel Sourcing Strategy:** Companies distribute high-paying listings across both broad job boards like Indeed, LinkedIn, and targeted platforms like Y Combinator, Built In NYC, ZipRecruiter, Recruit.net, and Get.It to reach qualified candidates.

![Top Paying Jobs](/assets/1_top_pays_job_chart1.png)
*Bar graph visualizing the salary for the top 10 salaries for Data Analysts. Claude.ai generated this graph from my SQL query results*

### 2. Skills For Top-Paying Job
To identify the technical skills required for top-paying jobs, I joined the job postings with skills data, revealing the capabilities employers prioritize for high-salary roles.

```sql
WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        job_via,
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
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills_dim.skills

FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id

ORDER BY
    salary_year_avg DESC
```

The following insights highlight the skills for top 10 highest paying Data Analyst opportunities in 2023 (the top paying jobs with no information about skills required are not into consideration):
- **Core Data Foundation:** **SQL** and **Python** (including **Pandas**) lead the list as the primary technical backbone for querying, analyzing, and processing data in high-paying roles.
- **Visualization & Reporting:** **Tableau** stands out as the top visualization tool, supported by **Power BI** and **Excel** for sharing insights and reporting.
- **Cloud:** Alongside analytical programming, employers also look for cloud and data warehouse skills (such as **Snowflake, AWS, and Azure**).

![Top Paying Jobs Skills](/assets/2_top_pays_job_skills_chart.jpeg)
*Bar graph visualizing the number of mention skills for the top 10 salaries for Data Analysts. Gemini generated this graph from my SQL query results*

### 3. In-Demand Skills For Data Analyst
This query counted the job postings that mention each skill, to show which skills ask for most.

```sql
SELECT 
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = True
GROUP BY
    skills_dim.skills
ORDER BY
    demand_count DESC
LIMIT 5
```

The following insights highlight the most demanded skills for Data Analyst opportunities in 2023:
- **SQL** is the most in-demand skill by a clear margin. Employers ask for it far more often than anything else, which makes it the foundation for data analyst roles.
- **Excel** and **Python** are close behind. Traditional spreadsheets still edge out Python, which shows that employers want analysts who are comfortable with everyday tools as well as programming.
- Visualization tools, **Tableau** and **Power BI**, also make the top five. Presenting data in dashboards matters nearly as much as processing it. 

![Most Demanded Skills](/assets/3_most-demanded_skills_chart.png)
*Column graph visualizing the top 5 most demanded skills for Data Analysts. Claude.ai generated this graph from my SQL query results*

### 4. Top Skills By Salary
Investigate the average salaries related to each skill to reveals which are the most rewarding skills.

```sql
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
```

The following insights highlight the top skills by salary for Data Analyst opportunities in 2023:
- **Big data and engineering skills pay the most.** **PySpark** leads by a wide margin, and **Databricks, Airflow,** and **Kubernetes** also make the list. Analysts who can handle large-scale data and build pipelines are paid more than those who work only at the analysis level.
- **Python libraries for data science rank consistently high. Pandas, NumPy, Jupyter, and scikit-learn** all appear, along with AI platforms like DataRobot and Watson. Skills around Python are both in high demand and well paid.
- **Development and collaboration tools are also required. Bitbucket, GitLab, Jenkins,** and **Linux** suggest that analysts who understand version control and software-engineering workflows are worth more. Two programming languages, **Swift** and **Go**, also make the list, which shows that coding skills beyond **SQL** and **Python** are rewarded as well.

![Top SKills By Salary](/assets/4_top-skills_by_salary_chart.png)
*Treemap graph visualizing the top skills by salary for Data Analysts. Claude.ai generated this graph from my SQL query results*

### 5. Most Optimal Skills
By combining demand and salary data, this query points to skills that are both in high demand and well paid, which makes them a strong investment for anyone planning what to learn next or career development in Data Analyst roles.

```sql
WITH skills_demand AS (
    SELECT 
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_work_from_home = True AND
        salary_year_avg IS NOT NULL
    GROUP BY
        skills_dim.skill_id
), skills_average_salary AS (
    SELECT 
        skills_job_dim.skill_id,
        ROUND(AVG(salary_year_avg)) AS average_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_work_from_home = True AND
        salary_year_avg IS NOT NULL
    GROUP BY
        skills_job_dim.skill_id
)

SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    skills_demand.demand_count,
    skills_average_salary.average_salary
FROM
    skills_demand
INNER JOIN skills_average_salary ON skills_demand.skill_id = skills_average_salary.skill_id
WHERE
    demand_count > 10
ORDER BY
    average_salary DESC,
    demand_count DESC
LIMIT 25;
```
The following insights highlight the most optimal skills for Data Analyst opportunities in 2023:
- **Specialized skills command the highest salaries despite lower demand.** Niche expertise in cloud and big data technologies, such as **Go, Hadoop, Snowflake,** and **Azure** rank at the very top for financial compensation.
- **Foundational skills dominate overall job market demand.** Core data analysis tools like **SQL, Python, Tableau, R,** and **Power BI** account for the highest volume of job postings. Despite not commanding top-tier salaries, these competencies serve as fundamental requirements heavily prioritized by employers.
- **Python and R offer the best balance between job availability and earning potential**. Among all high-demand skills, only **Python** and **R** are above the $100,000 average salary mark.

Table of the most optimal skills for data analysts, sorted by average salary:

| Skills     | Demand Count | Average Salary |
|------------|--------------|----------------|
| go         | 27           | $115,320       |
| confluence | 11           | $114,210       |
| hadoop     | 22           | $113,193       |
| snowflake  | 37           | $112,948       |
| azure      | 34           | $111,225       |
| bigquery   | 13           | $109,654       |
| aws        | 32           | $108,317       |
| java       | 17           | $106,906       |
| ssis       | 12           | $106,683       |
| jira       | 20           | $104,918       |
| oracle     | 37           | $104,534       |
| looker     | 49           | $103,795       |
| nosql      | 13           | $101,414       |
| python     | 236          | $101,397       |
| r          | 148          | $100,499       |
| redshift   | 16           | $99,936        |
| qlik       | 13           | $99,631        |
| tableau    | 230          | $99,288        |
| ssrs       | 14           | $99,171        |
| spark      | 13           | $99,077        |
| c++        | 11           | $98,958        |
| sas        | 63           | $98,902        |
| sas        | 63           | $98,902        |
| sql server | 35           | $97,786        |
| javascript | 20           | $97,587        |
| power bi   | 110          | $97,431        |
| sql        | 398          | $97,237        |
| flow       | 28           | $97,200        |
| alteryx    | 17           | $94,145        |
| spss       | 24           | $92,170        |

*Table of the most optimal skills for data analysts. Only skills with more than 10 mentions are included.*

# Insights
Based on the analysis conducted, here are the main insights uncovered:
- **Top-Paying Data Analyst Roles:** High-paying remote positions are heavily weighted toward **leadership** and **senior roles (Director, Associate Director, Principal)** as well as **domain** or **technical specialization** across industries such as tech, telecom, healthcare, and autonomous mobility.

- **Skills for Top-Paying Jobs: SQL**  and **Python** (including **Pandas**) serve as the core technical foundation for top-paying roles, supported by visualization and reporting tools **(Tableau, Power BI, Excel)** and cloud/data warehouse platforms **(Snowflake, AWS, Azure)**.

- **Most In-Demand Skills:** Broad market demand for Data Analysts is anchored by **SQL**, followed closely by **Excel** and **Python** for data manipulation, **Tableau** and **Power BI** for dashboarding and reporting.

- **Top Skills by Salary:** Big data, data engineering, and software-adjacent skills, such as **PySpark, Databricks, Airflow, Kubernetes, Pandas, NumPy, Jupyter, scikit-learn, Go, Swift, GitLab, Bitbucket, Jenkins,** and **Linux** command higher pay than basic analysis.

- **Most Optimal Skills (Demand vs. Salary): SQL** leads in demand (398 postings), **Go** leads in average pay ($115,320), while **Python** ($101,397) and **R** ($100,499) strike a **strong balance between high demand and average salaries above $100,000**.
