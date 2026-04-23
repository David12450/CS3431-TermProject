-- Insert a new project to the Proj table; insert only project id, title , start and end dates.
-- Make the project duration less than 30 days
INSERT INTO Proj (proj_id, ptitle, startdate, enddate)
VALUES (5, 'K-12 Education',to_date('2026-03-15','yyyy/mm/dd'), to_date('2026-03-31','yyyy/mm/dd'));

-- Insert one tuple to ProjEmp and have the employee work on the new project you added.
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (5, '111-00-1111', to_date('2026/03/16','yyyy/mm/dd'));

-- Q1
-- Find the employees who worked on a project that was shorter than 30 days.
-- Return the employee names, their department names, project ids and titles,
-- start and end date of the project, and the project duration.
-- Order by project ids.


-- Q2
--Projects that doesn't have any employees working on them.
-- Return the project id, title, start and end date of the project.


-- Q3
-- The number of employees working on each project and the average employee salary per project. 
-- Return the project id, title, the number of employees working on the project, and their average salary. 
-- Order by project id.


-- Q4
-- Find the projects which has at least 10 employees working on them.
-- Return the project id, title, the number of distinctemployees working on the project, and their average salary.
-- Order by project id.
