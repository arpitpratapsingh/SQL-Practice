SELECT 'regions' AS table_name, COUNT(*) AS row_count FROM regions
UNION ALL SELECT 'countries', COUNT(*) FROM countries
UNION ALL SELECT 'locations', COUNT(*) FROM locations
UNION ALL SELECT 'departments', COUNT(*) FROM departments
UNION ALL SELECT 'jobs', COUNT(*) FROM jobs
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'job_history', COUNT(*) FROM job_history;
