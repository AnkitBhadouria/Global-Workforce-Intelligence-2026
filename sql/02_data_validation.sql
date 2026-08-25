-- Global Workforce Intelligence 2026
-- Data-quality and reconciliation checks.

USE workforce_intelligence;

-- 1. Record counts
SELECT 'jobs' AS table_name, COUNT(*) AS row_count FROM jobs
UNION ALL
SELECT 'technology_level', COUNT(*) FROM technology_level;

-- Expected: jobs ≈ 15,000; technology_level = 53,947.

-- 2. Missing values
SELECT
    SUM(job_id IS NULL OR job_id='') AS missing_job_id,
    SUM(job_title IS NULL OR job_title='') AS missing_job_title,
    SUM(company_name IS NULL OR company_name='') AS missing_company,
    SUM(location IS NULL OR location='') AS missing_location,
    SUM(salary_min_usd IS NULL) AS missing_min_salary,
    SUM(salary_max_usd IS NULL) AS missing_max_salary,
    SUM(tech_stack IS NULL OR tech_stack='') AS missing_tech_stack,
    SUM(source IS NULL OR source='') AS missing_source,
    SUM(description IS NULL OR description='') AS missing_description,
    SUM(date_posted IS NULL) AS missing_date
FROM jobs;

-- 3. Duplicate job IDs
SELECT job_id, COUNT(*) AS duplicate_count
FROM jobs
GROUP BY job_id
HAVING COUNT(*) > 1;

-- 4. Invalid salary records
SELECT COUNT(*) AS invalid_salary_records
FROM jobs
WHERE salary_min_usd < 0
   OR salary_max_usd < 0
   OR salary_min_usd > salary_max_usd
   OR salary_mid_usd < salary_min_usd
   OR salary_mid_usd > salary_max_usd;

-- 5. Date range
SELECT MIN(date_posted) AS earliest_posted,
       MAX(date_posted) AS latest_posted
FROM jobs;

-- 6. Technology-level validation
SELECT COUNT(*) AS technology_rows FROM technology_level;
SELECT COUNT(DISTINCT technology) AS unique_technologies FROM technology_level;

SELECT technology, COUNT(*) AS job_count
FROM technology_level
GROUP BY technology
ORDER BY job_count DESC;

-- 7. Orphan technology records
SELECT COUNT(*) AS orphan_technology_records
FROM technology_level t
LEFT JOIN jobs j ON t.job_id = j.job_id
WHERE j.job_id IS NULL;

-- Expected: 0.

-- 8. Derived-field completeness
SELECT
    SUM(salary_mid_usd IS NULL) AS missing_salary_mid,
    SUM(work_mode IS NULL OR work_mode='') AS missing_work_mode,
    SUM(job_level IS NULL OR job_level='') AS missing_job_level,
    SUM(region IS NULL OR region='') AS missing_region
FROM jobs;
