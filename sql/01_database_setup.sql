-- Global Workforce Intelligence 2026
-- Creates the main jobs table and normalized technology table.

CREATE DATABASE IF NOT EXISTS workforce_intelligence;
USE workforce_intelligence;

CREATE TABLE IF NOT EXISTS jobs (
    job_id VARCHAR(255) NOT NULL,
    job_title VARCHAR(255) NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    location VARCHAR(255) NOT NULL,
    salary_min_usd INT NOT NULL,
    salary_max_usd INT NOT NULL,
    tech_stack TEXT NOT NULL,
    source VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    date_posted DATETIME NOT NULL,
    salary_mid_usd DECIMAL(12,2),
    work_mode VARCHAR(100),
    job_level VARCHAR(100),
    region VARCHAR(100),
    PRIMARY KEY (job_id)
);

UPDATE jobs
SET salary_mid_usd = ROUND((salary_min_usd + salary_max_usd) / 2, 2)
WHERE salary_mid_usd IS NULL;

CREATE TABLE IF NOT EXISTS technology_level (
    job_id VARCHAR(255) NOT NULL,
    job_title VARCHAR(255),
    company_name VARCHAR(255),
    location VARCHAR(255),
    technology VARCHAR(255) NOT NULL,
    salary_min_usd INT,
    salary_max_usd INT,
    salary_mid_usd DECIMAL(12,2),
    work_mode VARCHAR(100),
    job_level VARCHAR(100),
    region VARCHAR(100),
    source VARCHAR(100),
    INDEX idx_technology (technology),
    INDEX idx_technology_job_id (job_id),
    INDEX idx_technology_job_title (job_title)
);
