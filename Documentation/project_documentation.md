# Global Workforce Intelligence 2026 — Project Documentation

## 1. Overview

An end-to-end workforce analytics and business intelligence project using Python, SQL, MySQL and Power BI to analyze technology job demand, salary, skills, locations, work modes and career opportunities.

## 2. Business Questions

- Which roles are most in demand?
- Which companies and locations have the most postings?
- How do salaries vary by role and career level?
- Which technologies are most requested?
- Which technologies have stronger salary associations?
- How do remote and on-site opportunities compare?
- Which Data & AI careers provide strong opportunities?

## 3. Workflow

```text
Raw Data
  ↓
Python / Pandas
  ↓
Cleaning + Validation + Feature Engineering
  ↓
MySQL
  ↓
SQL Validation + Analysis
  ↓
Technology Normalization
  ↓
Power BI + DAX
  ↓
5-page Workforce Intelligence Dashboard
```

## 4. Tools

Python, Pandas, NumPy, Matplotlib, Seaborn, MySQL, MySQL Workbench, Power BI, DAX, Git and GitHub.

## 5. Data Quality

The project included missing-value, duplicate, salary, date, record-count and technology-normalization checks. The validated main datasets had zero missing values, zero duplicate rows and zero invalid salary records. The main workforce dataset contains approximately 15,000 jobs and the normalized technology table contains 53,947 records.

## 6. Technology Normalization

The original `tech_stack` field can contain several technologies in one cell, for example:

`Python, SQL, TensorFlow, PyTorch`

The `technology_level` table converts this into one technology per row. This enables technology-demand and technology-salary analysis without changing the original `jobs` table.

## 7. Power BI Pages

### Page 1 — Global Workforce Intelligence
Executive overview of jobs, companies, locations, salary, remote work, regions, sources and job levels.

### Page 2 — Job Market & Demand
Job-role demand, company hiring, locations, career levels, sources and posting trends.

### Page 3 — Salary Intelligence
Average, median, minimum and maximum salary plus salary comparisons by role, region, career level and work mode.

### Page 4 — Skills & Technology Intelligence
Technology demand, technology salary, technology-by-role, technology-by-career-level and Data & AI technology analysis.

### Page 5 — Career & Opportunity Intelligence
Demand-vs-salary analysis, high-paying roles, Data & AI careers, remote roles, high-paying locations and career-level filtering.

## 8. Key Findings

- Python is the most frequently occurring technology in the normalized data.
- Backend Developer is among the highest-volume roles.
- Senior Data Scientist is one of the highest-paying roles.
- Average salary is approximately $121.58K.
- Median salary is approximately $110.88K.
- Remote jobs represent approximately 24.97% of the main dataset.
- Mid-level roles form the largest career-level segment.
- Senior and lead Data & AI roles show strong salary potential.

## 9. Recommendations

Job seekers can compare demand and salary together, prioritize high-demand technologies and evaluate remote opportunities. Employers can use salary and skill-demand patterns for workforce planning and compensation benchmarking.

## 10. Limitations

Job postings are not the same as actual hires. Advertised salaries are not guaranteed compensation. The dataset is a curated/synthetic workforce dataset and should not be treated as an official labor-market census.

## 11. Future Enhancements

Forecasting, NLP skill extraction, salary prediction, skill-gap analysis, automated refresh, geographic maps and Power BI Service deployment.
