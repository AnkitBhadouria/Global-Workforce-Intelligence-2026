# Global Workforce Intelligence 2026 — Data Dictionary

## Main table: `jobs`

| Column | Type | Description |
|---|---|---|
| `job_id` | VARCHAR | Unique job posting identifier |
| `job_title` | VARCHAR | Advertised job role |
| `company_name` | VARCHAR | Employer/organization |
| `location` | VARCHAR | Job location |
| `salary_min_usd` | INT | Minimum advertised annual salary |
| `salary_max_usd` | INT | Maximum advertised annual salary |
| `salary_mid_usd` | DECIMAL | Salary midpoint: `(min + max) / 2` |
| `tech_stack` | TEXT | Comma-separated technology stack |
| `source` | VARCHAR | Job-posting source |
| `description` | TEXT | Job description |
| `date_posted` | DATETIME | Posting date/time |
| `work_mode` | VARCHAR | Remote or location-based work arrangement |
| `job_level` | VARCHAR | Career seniority classification |
| `region` | VARCHAR | Broad geographic classification |

## Normalized table: `technology_level`

Each technology in `tech_stack` is stored as a separate row.

| Column | Type | Description |
|---|---|---|
| `job_id` | VARCHAR | Related job identifier |
| `job_title` | VARCHAR | Job title |
| `company_name` | VARCHAR | Company |
| `location` | VARCHAR | Location |
| `technology` | VARCHAR | One individual technology |
| `salary_min_usd` | INT | Minimum salary |
| `salary_max_usd` | INT | Maximum salary |
| `salary_mid_usd` | DECIMAL | Salary midpoint |
| `work_mode` | VARCHAR | Work arrangement |
| `job_level` | VARCHAR | Career level |
| `region` | VARCHAR | Region |
| `source` | VARCHAR | Posting source |

## Validated project figures

- Main workforce records: approximately 15,000
- Technology-level records: 53,947
- Missing values in validated main datasets: 0
- Duplicate rows in validated main datasets: 0
- Invalid salary records: 0
- Technologies visible in Power BI: 34
