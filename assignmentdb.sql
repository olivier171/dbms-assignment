NAMES: mwiseneza olivier
ID:27825                       GROUP:E
assignment OF DBMS:

1. SELECT  CONCAT(first_name, ' ', last_name) AS full_name  FROM employees;

2. SELECT LOWER(CONCAT(first_name, ' ', last_name)) AS full_name_lowercase FROM employees;

3. SELECT SUBSTRING(first_name, 1, 3) AS name_prefix FROM employees;
OR SELECT LEFT(FIRST_NAME,3) AS name_prefix FROM employees;

4. SELECT REPLACE(email, '@company.com', '@org.com') AS new_email FROM employees;

5. SELECT TRIM('   padded string   ') AS trimmed_string;

6. SELECT LENGTH(CONCAT(first_name, ' ', last_name)) AS name_length FROM employees;

7. SELECT INSTR(email, '@') AS at_position FROM employees;

8. SELECT CASE
 WHEN gender = 'M' THEN CONCAT('Mr. ', first_name, ' ', last_name) 
WHEN gender = 'F' THEN CONCAT('Ms. ', first_name, ' ', last_name)
ELSE CONCAT(first_name, ' ', last_name)
END AS titled_name FROM employees;

9. SELECT UPPER(project_name) AS project_name_upper from projects;

10. SELECT REPLACE(project_name, '-', '') AS cleaned_project_name from projects;

11. SELECT CONCAT('Emp: ', e.first_name, ' ', e.last_name, ' (', d.department_name, ')') AS employee_label from employees e. JOIN departments d ON e.department_id = d.department_id;

12. SELECT email, LENGTH(email) AS email_length from employees;

13. SELECT SUBSTRING(email, 1, INSTR(email, '@') - 1) AS email_last_name from employees;

14. SELECT CONCAT(UPPER(last_name), ', ', first_name) AS formatted_name from employees;

15.  SELECT CONCAT(e.first_name, ' ', e.last_name CASE
WHEN p.end_date IS NULL OR p.end_date > CURDATE() THEN ' (Active)'  ELSE ''
END) AS employee_status
 FROM employees e
 LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id
  LEFT JOIN projects p ON ep.project_id = p.project_id;

16. SELECT ROUND(salary, 0) AS rounded_salary from employees;

17. SELECT salary from employees WHERE MOD(salary, 2) = 0;

18. SELECT project_name, DATEDIFF(end_date, start_date) AS duration_days
 from projects WHERE end_date IS NOT NULL;

19. SELECT ABS(e1.salary - e2.salary) AS salary_difference
     from employees e1
     CROSS JOIN employees e2
    WHERE e1.employee_id = 101 AND e2.employee_id = 102;

20. SELECT salary * POWER(1.1, 1) AS increased_salary from employees;

21. SELECT FLOOR(RAND() * 1000) AS test_id;

22. SELECT salary, CEIL(salary) AS ceil_salary, FLOOR(salary) AS floor_salary from employees;

23.

24. SELECT salary
CASE
        WHEN salary >= 5000 THEN 'High'
WHEN salary >= 3000 THEN 'Medium' 
ELSE 'Low'
END AS salary_category from employees;

25. SELECT salary, LENGTH(CAST(FLOOR(salary) AS CHAR)) AS salary_digits From employees;

26. SELECT CURRENT_DATE AS today_date;

27. SELECT first_name, last_name, DATEDIFF(CURDATE(), hire_date) AS days_worked
   from employees;

28. SELECT first_name, last_name fromemployees
WHERE YEAR(hire_date) = YEAR(CURDATE());

29. SELECT NOW() AS current_datetime;

30. SELECT hire_date,YEAR(hire_date) AS hire_year,MONTH(hire_date) AS hire_month,
DAY(hire_date) AS hire_day from employees;

31. SELECT first_name, last_name from employees
WHERE hire_date < '2020-01-01';

32. SELECT project_name
from projects
WHERE end_date IS NOT NULL
AND DATEDIFF(CURDATE(), end_date) <= 30
AND DATEDIFF(CURDATE(), end_date) >= 0;

33. SELECT project_name, DATEDIFF(end_date, start_date) AS total_days
from projects
WHERE end_date IS NOT NULL;

34. CASE MONTH('2025-07-23') WHEN 7 THEN 'July'ELSE 'Unknown' END,' ',
DAY('2025-07-23'),  ', ',YEAR('2025-07-23')) AS formatted_date;

35. SELECT project_name,    CASE
WHEN end_date IS NULL THEN 'Ongoing'    ELSE 'Completed'END AS project_status
from projects;

36. SELECT salary, CASE WHEN salary >= 5000 THEN 'High'
WHEN salary >= 3000 THEN 'Medium'
ELSE 'Low'
END AS salary_label from employees;

37. SELECT COALESCE(email, 'No Email') AS email_status
From employees;

38. SELECT first_name, last_name,CASE WHEN hire_date < '2015-01-01' THEN 'Veteran'
ELSE 'Regular'
END AS employee_status
 from employees;

39. SELECT COALESCE(salary, 3000) AS adjusted_salary from employees;

40. SELECT d.department_name,
CASE
WHEN d.department_name = 'Information Technology' THEN 'IT'
WHEN d.department_name = 'Human Resources' THEN 'HR'
ELSE 'Other'
END AS department_category
From departments d;

41. SELECT e.first_name, e.last_name,
CASE
WHEN ep.project_id IS NULL THEN 'Unassigned'
ELSE 'Assigned'
END AS project_status from employees e
LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id;

42. SELECT salary,
CASE
WHEN salary > 6000 THEN 'Band A'
WHEN salary > 4000 THEN 'Band B'
ELSE 'Band C'
END AS tax_band from employees ; SELECT project_name,

43.SELECT project_name, 
       CASE 
           WHEN end_date IS NULL THEN 'Ongoing'
           WHEN DATEDIFF(end_date, start_date) < 180 THEN 'Short-term'
           WHEN DATEDIFF(end_date, start_date) < 365 THEN 'Mid-term'
           ELSE 'Long-term'
       END AS duration_type
FROM projects;

44. SELECT project_name,
CASE
WHEN DATEDIFF(end_date, start_date) IS NULL THEN 'Ongoing'
WHEN DATEDIFF(end_date, start_date) > 365 THEN
CASE
WHEN DATEDIFF(end_date, start_date) > 730 THEN 'Very Long'
ELSE 'Long' END ELSE 'Short' END AS duration_label from projects;

45. SELECT CONCAT(COALESCE(first_name, 'Unknown'), ' ', COALESCE(last_name, 'Unknown')) AS full_name from employees;

46. SELECT CONCAT(first_name, ' ', last_name) AS full_name,
CASE
WHEN LENGTH(CONCAT(first_name, ' ', last_name)) > 10 THEN 'Long Name'
ELSE 'Short Name'
END AS name_length_label from employees;

47. SELECT email,
CASE
WHEN UPPER(email) LIKE '%TEST%' THEN 'Dummy Account'
ELSE 'Regular Account'
END AS account_type from employees;

48. SELECT first_name, last_name,
CASE
WHEN YEAR(hire_date) < 2015 THEN 'Senior'
WHEN YEAR(hire_date) < 2020 THEN 'Mid-level'
ELSE 'Junior'
END AS seniority from employees;

49. SELECT salary,
CASE
WHEN salary >= 5000 THEN '10% Increment'
WHEN salary >= 3000 THEN '7% Increment'
ELSE '5% Increment'
END AS increment_range from employees;

50. SELECT first_name, last_name,
CASE
WHEN MONTH(hire_date) = MONTH(CURDATE()) THEN 'This Month'
ELSE 'Not This Month'
END AS anniversary_status from employees;
