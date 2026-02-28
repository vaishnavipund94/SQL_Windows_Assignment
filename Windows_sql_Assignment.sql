USE OFFICE;

#1. Retrieve each employee with the highest salary in their department using FIRST_VALUE() over department_id ordered by emp_sal desc.
SELECT EMP_ID, EMP_NAME, DEPT_ID, EMP_SAL,
FIRST_VALUE(EMP_NAME) OVER ( PARTITION BY DEPT_ID
ORDER BY EMP_SAL DESC)
FROM EMP;

#2. Retrieve each employee with the lowest salary in their department using FIRST_VALUE() over department_id ordered by emp_sal asc.
SELECT EMP_ID, EMP_NAME, DEPT_ID, EMP_SAL,
FIRST_VALUE(EMP_NAME) OVER(PARTITION BY DEPT_ID
ORDER BY EMP_SAL ASC)
FROM EMP;

#3. Show, for each employee, the first (earliest) emp_date_of_joining in their department using FIRST_VALUE() over department_id 
#ordered by emp_date_of_joining.
SELECT EMP_NAME, emp_date_of_joining, DEPT_ID,
FIRST_VALUE(emp_date_of_joining) OVER(PARTITION BY DEPT_ID
ORDER BY emp_date_of_joining)
FROM EMP;

#4. Show, for each employee, the last (most recent) emp_date_of_joining in their department using LAST_VALUE() with a proper window
# frame over department_id ordered by emp_date_of_joining.
SELECT EMP_ID, EMP_DATE_OF_JOINING, DEPT_ID,
LAST_VALUE(emp_date_of_joining) OVER (PARTITION BY DEPT_ID
ORDER BY emp_date_of_joining
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM EMP;

#5. For each department, display each employee along with the top paid employee name using FIRST_VALUE(emp_name) over department_id
#ordered by emp_sal desc.
SELECT EMP_NAME, DEPT_ID, EMP_SAL,
FIRST_VALUE(EMP_NAME) OVER(PARTITION BY DEPT_ID
ORDER BY EMP_SAL DESC)
FROM EMP;

#6. For each project_id, show each employee along with the lowest salary in the project
#using FIRST_VALUE(emp_sal) over project_id ordered by emp_sal asc.
SELECT PROJECT_ID, EMP_SAL, EMP_ID,
FIRST_VALUE(EMP_SAL) OVER(PARTITION BY PROJECT_ID
ORDER BY EMP_SAL ASC)
FROM EMP;

#7. For each city, display the employee who joined first using FIRST_VALUE(emp_name)
#over emp_city ordered by emp_date_of_joining.
SELECT EMP_CITY,EMP_DATE_OF_JOINING, EMP_NAME,
FIRST_VALUE (EMP_NAME) OVER (PARTITION BY EMP_CITY
ORDER BY EMP_DATE_OF_JOINING)
FROM EMP;

#8. For each city, display the employee who joined last using LAST_VALUE(emp_name)
#with correct frame over emp_city ordered by emp_date_of_joining.
SELECT EMP_CITY,EMP_DATE_OF_JOINING, EMP_NAME,
LAST_VALUE(EMP_NAME) OVER(PARTITION BY EMP_CITY
ORDER BY EMP_DATE_OF_JOINING
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM EMP;

#9. Within each department, compute CUME_DIST() of employees by salary (ascending)
#and display employee_id, emp_name, department_id, emp_sal, cume_dist.
SELECT EMP_ID,EMP_NAME,DEPT_ID,EMP_SAL,
CUME_DIST() OVER (PARTITION BY DEPT_ID
ORDER BY EMP_SAL ASC)
FROM EMP;

#10. Within each department, compute PERCENT_RANK() of employees by salary
#(ascending) and display employee_id, emp_name, department_id, emp_sal, percent_rank.
SELECT DEPT_ID,EMP_ID, EMP_NAME, EMP_SAL, 
PERCENT_RANK() OVER (PARTITION BY DEPT_ID
ORDER BY EMP_SAL ASC)
FROM EMP;

#11. Within each project, compute CUME_DIST() by joining date (ascending) to understand relative seniority inside each project.
SELECT PROJECT_ID, EMP_DATE_OF_JOINING,
CUME_DIST() OVER (PARTITION BY PROJECT_ID
ORDER BY EMP_DATE_OF_JOINING)
FROM EMP;

#12. Within each city, compute PERCENT_RANK() by salary (descending) to see relative pay position per city.
SELECT EMP_CITY, EMP_NAME, EMP_SAL,
PERCENT_RANK() OVER (PARTITION BY EMP_CITY
ORDER BY EMP_SAL DESC)
FROM EMP;

#13. Filter employees whose CUME_DIST() by salary within their department is greater than or equal to 0.80.
SELECT * 
FROM (SELECT EMP_NAME,EMP_SAL,DEPT_ID,
CUME_DIST() OVER (
PARTITION BY DEPT_ID
ORDER BY EMP_SAL ASC) FROM EMP) 
WHERE CUME_DIST_ >= 0.80;

#14. Filter employees whose PERCENT_RANK() by salary within their department is 0 (highest salary ties).
SELECT EMP_NAME, EMP_SAL, DEPT_ID
FROM (SELECT
 EMP_NAME, EMP_SAL, DEPT_ID,
PERCENT_RANK() OVER (PARTITION BY DEPT_ID
ORDER BY EMP_SAL DESC) AS PERC_RANK FROM EMP
) E
WHERE PERC_RANK = 0;

#15. Compute running total salary within each department ordered by emp_date_of_joining using SUM(emp_sal) OVER (PARTITION BY 
#department_id ORDER BY emp_date_of_joining).
SELECT EMP_ID, EMP_NAME, DEPT_ID, EMP_DATE_OF_JOINING, EMP_SAL,
SUM(EMP_SAL)
OVER ( PARTITION BY DEPT_ID
ORDER BY EMP_DATE_OF_JOINING) 
FROM EMP;

#16. Compute running total salary within each project ordered by emp_date_of_joining using SUM() OVER (PARTITION BY project_id ORDER BY emp_date_of_joining).
SELECT EMP_SAL, PROJECT_ID, EMP_DATE_OF_JOINING,
SUM(EMP_SAL)
OVER (PARTITION BY PROJECT_ID ORDER BY EMP_DATE_OF_JOINING)
FROM EMP;

#17. Compute running count of employees within each department ordered by emp_date_of_joining using COUNT(*) OVER (PARTITION BY
 #department_id ORDER BY emp_date_of_joining
 SELECT EMP_ID, EMP_NAME, DEPT_ID, EMP_DATE_OF_JOINING,
 COUNT(*) OVER (PARTITION BY DEPT_ID ORDER BY EMP_DATE_OF_JOINING)
 FROM EMP;
 
#18. For each employee, show department-wise total salary using SUM(emp_sal) OVER (PARTITION BY department_id) without ORDER BY.
SELECT EMP_ID, EMP_NAME, EMP_SAL, DEPT_ID,
SUM(EMP_SAL) OVER (PARTITION BY DEPT_ID)
FROM EMP;

#19. For each employee, show project-wise total salary using SUM(emp_sal) OVER (PARTITION BY project_id) without ORDER BY.
SELECT EMP_ID, EMP_NAME, PROJECT_ID, EMP_SAL,
SUM(EMP_sAL) OVER (PARTITION BY PROJECT_ID)
FROM EMP;

#20. For each employee, show city-wise total salary using SUM(emp_sal) OVER  (PARTITION BY emp_city).
SELECT EMP_NAME, EMP_SAL, EMP_CITY,
SUM(EMP_SAL) OVER (PARTITION BY EMP_CITY)
FROM EMP;

#21. Calculate department-wise average salary for every employee using AVG(emp_sal) OVER (PARTITION BY department_id).
SELECT DEPT_ID, EMP_SAL, EMP_NAME,
AVG(EMP_SAL) OVER (PARTITION BY DEPT_ID) 
FROM EMP;

#22. Calculate project-wise average salary for every employee using AVG(emp_sal) OVER (PARTITION BY project_id).
SELECT PROJECT_ID, EMP_NAME, EMP_SAL, 
AVG(EMP_SAL) OVER (PARTITION BY PROJECT_ID)
FROM EMP;

#23. Calculate city-wise average salary for every employee using AVG(emp_sal) OVER (PARTITION BY emp_city).
SELECT EMP_ID, EMP_CITY, EMP_SAL,
AVG(EMP_SAL) OVER (PARTITION BY EMP_CITY)
FROM EMP;

#24. Calculate designation-wise average salary for every employee using AVG(emp_sal) OVER (PARTITION BY emp_desg).
SELECT EMP_ID, EMP_DESG, EMP_SAL, 
AVG(EMP_SAL) OVER (PARTITION BY EMP_DESG)
FROM EMP;

#25. Display employees whose salary is greater than their department average salary using window avg.
SELECT EMP_NAME, EMP_SAL, DEPT_ID
FROM (SELECT EMP_ID,EMP_NAME,DEPT_ID,EMP_SAL,
AVG(EMP_SAL) OVER (PARTITION BY DEPT_ID) AS DEPT_AVG
FROM EMP) empl
WHERE EMP_SAL > DEPT_AVG;

#26. Show department-wise minimum salary beside each employee using MIN(emp_sal) OVER (PARTITION BY department_id).
SELECT DEPT_ID, EMP_NAME, EMP_SAL, 
MIN(EMP_SAL) OVER (PARTITION BY DEPT_ID) 
FROM EMP;

#27. Show department-wise maximum salary beside each employee using MAX(emp_sal) OVER (PARTITION BY department_id).
SELECT DEPT_ID, EMP_NAME, EMP_SAL,
MAX(EMP_sAL) OVER (PARTITION BY DEPT_ID)
FROM EMP;

#28. Show project-wise minimum and maximum salary beside each employee using MIN(emp_sal) OVER (PARTITION BY project_id) and 
#MAX(emp_sal) OVER (PARTITION BY project_id).
SELECT EMP_ID, EMP_NAME, EMP_SAL, PROJECT_ID,
MIN(EMP_SAL) OVER (PARTITION BY PROJECT_ID) ,
MAX(EMP_SAL) OVER (PARTITION BY PROJECT_ID)
FROM EMP;

#29. Show city-wise minimum and maximum salary beside each employee using MIN(emp_sal) OVER (PARTITION BY emp_city) and MAX(emp_sal) 
#OVER (PARTITION BY emp_city).
SELECT EMP_CITY, EMP_SAL, EMP_CITY,
MIN(EMP_SAL) OVER (PARTITION BY EMP_CITY),
MAX(EMP_SAL) OVER (PARTITION BY EMP_CITY)
FROM EMP;

#30. Show designation-wise minimum and maximum salary beside each employee using MIN(emp_sal) OVER (PARTITION BY emp_desg) 
#and MAX(emp_sal) OVER (PARTITION BY emp_desg).
SELECT EMP_ID, EMP_NAME, EMP_SAL, EMP_DESG,
MIN(EMP_SAL) OVER (PARTITION BY EMP_DESG) ,
MAX(EMP_SAL) OVER (PARTITION BY EMP_DESG) 
FROM EMP;

#31. Calculate a 3-row moving average of salary within each department ordered by emp_date_of_joining using AVG 
#OVER with ROWS BETWEEN 2 PRECEDING AND CURRENT ROW.
SELECT EMP_ID, EMP_NAME, DEPT_ID, EMP_SAL, EMP_DATE_OF_JOINING,
AVG(EMP_SAL) OVER (PARTITION BY DEPT_ID
ORDER BY EMP_DATE_OF_JOINING
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM EMP;

#32. Calculate a 5-row moving average of salary within each project ordered by emp_date_of_joining.
SELECT EMP_ID, EMP_NAME, PROJECT_ID, EMP_SAL, EMP_DATE_OF_JOINING,
AVG(EMP_SAL) OVER (PARTITION BY PROJECT_ID
ORDER BY EMP_DATE_OF_JOINING
ROWS BETWEEN 4 PRECEDING AND CURRENT ROW)
FROM EMP;

#33. Calculate a 3-row moving average of salary within each city ordered by emp_date_of_joining.
SELECT EMP_ID, EMP_NAME, EMP_CITY, EMP_SAL, EMP_DATE_OF_JOINING,
AVG(EMP_SAL) OVER (
PARTITION BY EMP_CITY
ORDER BY EMP_DATE_OF_JOINING
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM EMP;

#34. Compute a moving sum of salary (3-row window) within each department ordered by emp_date_of_joining using SUM OVER with ROWS frame.
SELECT EMP_ID, EMP_NAME, DEPT_ID, EMP_SAL, EMP_DATE_OF_JOINING,
SUM(EMP_SAL) OVER (PARTITION BY DEPT_ID
ORDER BY EMP_DATE_OF_JOINING
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM EMP;

#35. Compute moving minimum salary (3-row window) within each department ordered by emp_date_of_joining using MIN OVER with ROWS frame.
SELECT EMP_ID, EMP_NAME, DEPT_ID, EMP_SAL, EMP_DATE_OF_JOINING,
MIN(EMP_SAL) OVER (PARTITION BY DEPT_ID
ORDER BY EMP_DATE_OF_JOINING
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM EMP;

#36. Compute moving maximum salary (3-row window) within each department ordered by emp_date_of_joining using MAX OVER with ROWS frame.
SELECT EMP_ID, EMP_NAME, DEPT_ID, EMP_SAL, EMP_DATE_OF_JOINING,
MAX(EMP_SAL) OVER (PARTITION BY DEPT_ID
ORDER BY EMP_DATE_OF_JOINING
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM EMP;


#37. Using FIRST_VALUE and LAST_VALUE, show for each employee the difference between their salary and the last salary in their department ordered by salary ascending.
#38. Using SUM() OVER and AVG() OVER, show each employee’s salary and the percentage difference from department average salary.

#39. Using CUME_DIST(), label employees as Top Quartile if cume_dist >= 0.75 within department by salary.40. Using PERCENT_RANK(), identify 
#employees in each project whose percent_rank is <= 0.10 when ordered by salary descending

#40. Using PERCENT_RANK(), identify employees in each project whose percent_rank is <= 0.10 when ordered by salary descending.
SELECT EMP_ID, EMP_NAME, PROJECT_ID, EMP_SAL
FROM (SELECT EMP_ID, EMP_NAME, PROJECT_ID, EMP_SAL,
PERCENT_RANK() OVER (
PARTITION BY PROJECT_ID
ORDER BY EMP_SAL DESC
) AS PR
FROM EMP) E
WHERE PR <= 0.10;