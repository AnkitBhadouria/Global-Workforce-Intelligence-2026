# Global Workforce Intelligence 2026

## Project Overview

Global Workforce Intelligence 2026 is an end-to-end data analytics and business intelligence project analyzing technology job-market trends, salary patterns, technology demand, and career opportunities.

The project combines Python, SQL, MySQL and Power BI to transform raw workforce data into an interactive five-page analytical dashboard.

## Business Objective

The objective is to answer key workforce and career-market questions:

- What technology roles are most in demand?
- Which companies have the highest number of job postings?
- Which locations have the strongest hiring demand?
- What are the salary patterns across job roles and career levels?
- Which technologies are most frequently requested?
- Which technologies are associated with higher salaries?
- Which Data & AI careers offer the strongest opportunities?
- Which roles provide attractive remote opportunities?

## Dataset

The project uses workforce and technology job-posting data containing:

- Job ID
- Job Title
- Company
- Location
- Salary Range
- Technology Stack
- Job Source
- Job Description
- Posting Date

The final workforce dataset contains approximately 15,000 job records.

The normalized technology-level dataset contains 53,947 technology records.

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySQL
- MySQL Workbench
- Power BI
- DAX
- Git & GitHub

## Data Analysis Process

The project follows an end-to-end analytics workflow:

1. Data extraction
2. Data loading
3. Data quality assessment
4. Data cleaning
5. Data transformation
6. Feature engineering
7. SQL validation
8. Exploratory data analysis
9. Technology-level normalization
10. Power BI data modeling
11. Dashboard development
12. Business insight generation

## Data Quality

Validation performed during the project included:

- Missing-value analysis
- Duplicate-record checks
- Salary validation
- Date validation
- Technology-stack validation
- Record-count reconciliation

The main workforce dataset contained no missing values or duplicate rows during validation.

## Power BI Dashboard

The final dashboard contains five analytical pages:

### 1. Global Workforce Intelligence

Provides an executive overview of:

- Total jobs
- Companies
- Locations
- Average salary
- Remote-job percentage
- Regional demand
- Job sources
- Job levels
- Work modes

### 2. Job Market & Demand

Analyzes:

- Most in-demand job roles
- Top hiring companies
- Top locations
- Career-level demand
- Job-posting trends
- Job sources

### 3. Salary Intelligence

Analyzes:

- Average salary
- Median salary
- Minimum salary
- Maximum salary
- Highest-paying roles
- Salary by region
- Salary by career level
- Remote vs on-site salary
- Salary ranges

### 4. Skills & Technology Intelligence

Analyzes:

- Technology demand
- Technology frequency
- Technology salary
- Technology demand by job role
- Technology demand by career level
- Data & AI technologies
- Technology salary by work mode

### 5. Career & Opportunity Intelligence

Analyzes:

- Job demand vs salary
- Highest-paying job roles
- Data & AI career opportunities
- Highest-paying remote roles
- Highest-paying locations
- Career-level opportunities

## Key Findings

Some important findings from the analysis include:

- Python is the most frequently occurring technology.
- Backend Developer is among the highest-volume job roles.
- Senior Data Scientist is one of the highest-paying roles.
- Remote roles represent approximately one-quarter of the workforce dataset.
- Mid-level positions account for the largest share of job postings.
- Salary varies substantially across job levels and locations.
- Data and AI roles show strong salary potential.
- Technology requirements vary significantly across job families.

## Project Architecture

```text
Raw Data
   ↓
Python
   ↓
Data Cleaning & Transformation
   ↓
MySQL
   ↓
SQL Validation & Analysis
   ↓
Power BI
   ↓
Interactive Workforce Intelligence Dashboard
