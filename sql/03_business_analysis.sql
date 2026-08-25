-- Global Workforce Intelligence 2026
-- Reusable analysis queries for Power BI validation and reporting.

USE workforce_intelligence;

-- 1. Overall summary
SELECT COUNT(*) AS total_jobs,
       COUNT(DISTINCT company_name) AS companies,
       COUNT(DISTINCT location) AS locations,
       ROUND(AVG(salary_mid_usd),2) AS average_salary,
       MIN(salary_min_usd) AS minimum_salary,
       MAX(salary_max_usd) AS maximum_salary
FROM jobs;

-- 2. Top roles
SELECT job_title, COUNT(*) AS job_count
FROM jobs
GROUP BY job_title
ORDER BY job_count DESC
LIMIT 15;

-- 3. Top companies
SELECT company_name, COUNT(*) AS job_count
FROM jobs
GROUP BY company_name
ORDER BY job_count DESC
LIMIT 15;

-- 4. Top locations
SELECT location, COUNT(*) AS job_count
FROM jobs
GROUP BY location
ORDER BY job_count DESC
LIMIT 15;

-- 5. Salary by role
SELECT job_title,
       COUNT(*) AS job_count,
       ROUND(AVG(salary_mid_usd),2) AS average_salary,
       ROUND(AVG(salary_min_usd),2) AS average_min_salary,
       ROUND(AVG(salary_max_usd),2) AS average_max_salary
FROM jobs
GROUP BY job_title
ORDER BY average_salary DESC;

-- 6. Salary by career level
SELECT job_level, COUNT(*) AS job_count,
       ROUND(AVG(salary_mid_usd),2) AS average_salary
FROM jobs
GROUP BY job_level
ORDER BY average_salary DESC;

-- 7. Remote vs on-site
SELECT work_mode, COUNT(*) AS job_count,
       ROUND(AVG(salary_mid_usd),2) AS average_salary
FROM jobs
GROUP BY work_mode
ORDER BY average_salary DESC;

-- 8. Remote percentage
SELECT COUNT(*) AS total_jobs,
       SUM(work_mode='Remote') AS remote_jobs,
       ROUND(100.0 * SUM(work_mode='Remote') / COUNT(*),2) AS remote_percentage
FROM jobs;

-- 9. Job sources
SELECT source, COUNT(*) AS job_count,
       ROUND(AVG(salary_mid_usd),2) AS average_salary
FROM jobs
GROUP BY source
ORDER BY job_count DESC;

-- 10. Technology demand
SELECT technology, COUNT(*) AS job_count
FROM technology_level
GROUP BY technology
ORDER BY job_count DESC;

-- 11. Technology salary
SELECT technology, COUNT(*) AS job_count,
       ROUND(AVG(salary_mid_usd),2) AS average_salary
FROM technology_level
GROUP BY technology
ORDER BY average_salary DESC;

-- 12. Technology by role
SELECT technology, job_title, COUNT(*) AS job_count
FROM technology_level
GROUP BY technology, job_title
ORDER BY technology, job_count DESC;

-- 13. Data & AI technology demand
SELECT technology, COUNT(*) AS job_count
FROM technology_level
WHERE job_title IN (
    'Data Scientist','Senior Data Scientist','Lead Data Scientist',
    'Data Engineer','Analytics Engineer','AI Researcher',
    'Machine Learning Engineer'
)
GROUP BY technology
ORDER BY job_count DESC;

-- 14. Highest-paying remote roles
SELECT job_title, COUNT(*) AS job_count,
       ROUND(AVG(salary_mid_usd),2) AS average_salary
FROM jobs
WHERE work_mode='Remote'
GROUP BY job_title
ORDER BY average_salary DESC
LIMIT 10;

-- 15. Highest-paying locations
SELECT location, COUNT(*) AS job_count,
       ROUND(AVG(salary_mid_usd),2) AS average_salary
FROM jobs
GROUP BY location
ORDER BY average_salary DESC
LIMIT 10;

-- 16. Demand vs salary for Page 5
SELECT job_title, COUNT(*) AS job_count,
       ROUND(AVG(salary_mid_usd),2) AS average_salary
FROM jobs
GROUP BY job_title
ORDER BY average_salary DESC;
