-- =====================================================
-- Student Achievement Documentation Platform
-- SELECT, JOIN, GROUP BY, HAVING, SUBQUERIES, VIEWS, SEQUENCES
-- Run AFTER the Create Table script and the Insert script
-- =====================================================
SET LINESIZE 200
SET PAGESIZE 100
COLUMN full_name FORMAT A22
COLUMN student_email FORMAT A28
COLUMN department_name FORMAT A42
COLUMN organization_name FORMAT A28
COLUMN title FORMAT A36
COLUMN project_title FORMAT A34
COLUMN course_name FORMAT A30
COLUMN member_role FORMAT A26
COLUMN record_type FORMAT A14
COLUMN supervisor_name FORMAT A22

PROMPT === Q1: All departments ===
SELECT * FROM Departments ORDER BY Department_ID;

PROMPT === Q2: Students enrolled in 2023 ===
SELECT Student_ID, Student_First_Name || ' ' || Student_Last_Name AS full_name, Student_Email
FROM Students
WHERE Student_Enrollment_Year = 2023
ORDER BY Student_ID;

PROMPT === Q3: Approved hours between 30 and 50 ===
SELECT Student_ID, Student_First_Name || ' ' || Student_Last_Name AS full_name, Student_Total_Approved_Hours
FROM Students
WHERE Student_Total_Approved_Hours BETWEEN 30 AND 50
ORDER BY Student_Total_Approved_Hours DESC, Student_ID;

PROMPT === Q4: Certificates that never expire ===
SELECT Certificate_ID, Certificate_Name AS title, Certificate_Issue_Date
FROM Certifications
WHERE Certificate_Expiry_Date IS NULL
ORDER BY Certificate_ID;

PROMPT === Q5: Projects whose title contains System or Portal ===
SELECT Project_ID, Project_Title, Project_Status
FROM Projects
WHERE Project_Title LIKE '%System%' OR Project_Title LIKE '%Portal%'
ORDER BY Project_ID;

PROMPT === Q6: JOIN - students with their departments ===
SELECT s.Student_ID, s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name, d.Department_Name
FROM Students s
JOIN Departments d ON s.Department_ID = d.Department_ID
ORDER BY s.Student_ID;

PROMPT === Q7: JOIN - activities with student, type and organization ===
SELECT s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name, a.Activity_Title AS title,
       t.Activity_Type_Name, o.Organization_Name, a.Activity_Hours, a.Activity_Status
FROM Activities a
JOIN Students s ON a.Student_ID = s.Student_ID
JOIN Activity_Types t ON a.Activity_Type_ID = t.Activity_Type_ID
JOIN Organizations o ON a.Organization_ID = o.Organization_ID
ORDER BY a.Activity_ID;

PROMPT === Q8: JOIN - project members, projects and courses ===
SELECT p.Project_Title, c.Course_Name, s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name, m.Member_Role
FROM Project_Members m
JOIN Projects p ON m.Project_ID = p.Project_ID
JOIN Courses c ON p.Course_Code = c.Course_Code
JOIN Students s ON m.Student_ID = s.Student_ID
ORDER BY p.Project_ID, s.Student_ID;

PROMPT === Q9: LEFT JOIN - students with no certificates ===
SELECT s.Student_ID, s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name
FROM Students s
LEFT JOIN Certifications c ON s.Student_ID = c.Student_ID
WHERE c.Certificate_ID IS NULL
ORDER BY s.Student_ID;

PROMPT === Q10: GROUP BY - number of students per department ===
SELECT d.Department_Name, COUNT(s.Student_ID) AS students_count
FROM Departments d
LEFT JOIN Students s ON d.Department_ID = s.Department_ID
GROUP BY d.Department_Name
ORDER BY students_count DESC;

PROMPT === Q11: GROUP BY - hours statistics per enrollment year ===
SELECT Student_Enrollment_Year, COUNT(*) AS students_count,
       ROUND(AVG(Student_Total_Approved_Hours), 2) AS avg_hours,
       MIN(Student_Total_Approved_Hours) AS min_hours, MAX(Student_Total_Approved_Hours) AS max_hours
FROM Students
GROUP BY Student_Enrollment_Year
ORDER BY Student_Enrollment_Year;

PROMPT === Q12: HAVING - departments with more than 5 students ===
SELECT d.Department_Name, COUNT(*) AS students_count
FROM Departments d
JOIN Students s ON d.Department_ID = s.Department_ID
GROUP BY d.Department_Name
HAVING COUNT(*) > 5
ORDER BY students_count DESC;

PROMPT === Q13: HAVING - students with 2 or more approved certificates ===
SELECT s.Student_ID, s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name,
       COUNT(*) AS certificates_count, SUM(c.Certificate_Equivalent_Hours) AS certificate_hours
FROM Students s
JOIN Certifications c ON s.Student_ID = c.Student_ID
WHERE UPPER(c.Certificate_Status) = 'APPROVED'
GROUP BY s.Student_ID, s.Student_First_Name, s.Student_Last_Name
HAVING COUNT(*) >= 2;

PROMPT === Q14: Subquery - students above the average hours ===
SELECT Student_ID, Student_First_Name || ' ' || Student_Last_Name AS full_name, Student_Total_Approved_Hours
FROM Students
WHERE Student_Total_Approved_Hours > (SELECT AVG(Student_Total_Approved_Hours) FROM Students)
ORDER BY Student_Total_Approved_Hours DESC, Student_ID;

PROMPT === Q15: Subquery with IN - students who did an internship ===
SELECT Student_ID, Student_First_Name || ' ' || Student_Last_Name AS full_name
FROM Students
WHERE Student_ID IN (SELECT Student_ID FROM Internships)
ORDER BY Student_ID;

PROMPT === Q16: NOT EXISTS - students not in any project ===
SELECT s.Student_ID, s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name
FROM Students s
WHERE NOT EXISTS (SELECT 1 FROM Project_Members m WHERE m.Student_ID = s.Student_ID)
ORDER BY s.Student_ID;

PROMPT === Q17: Correlated subquery - top student in each department ===
SELECT s.Department_ID, s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name, s.Student_Total_Approved_Hours
FROM Students s
WHERE s.Student_Total_Approved_Hours =
      (SELECT MAX(x.Student_Total_Approved_Hours) FROM Students x WHERE x.Department_ID = s.Department_ID)
ORDER BY s.Department_ID;

PROMPT === VIEW 1: approved achievements only ===
CREATE OR REPLACE VIEW V_Approved_Achievements AS
SELECT Student_ID, 'Activity' AS record_type, Organization_ID, Activity_Title AS title,
       Activity_End_Date AS achievement_date, Activity_Hours AS hours
FROM Activities
WHERE UPPER(Activity_Status) = 'APPROVED'
UNION ALL
SELECT Student_ID, 'Certification', Organization_ID, Certificate_Name,
       Certificate_Issue_Date, Certificate_Equivalent_Hours
FROM Certifications
WHERE UPPER(Certificate_Status) = 'APPROVED'
UNION ALL
SELECT Student_ID, 'Internship', Organization_ID, Internship_Role_Title,
       Internship_End_Date, Internship_Hours
FROM Internships
WHERE UPPER(Internship_Status) = 'APPROVED'
WITH READ ONLY;

PROMPT === VIEW 2: diploma supplement ===
CREATE OR REPLACE VIEW V_Diploma_Supplement AS
SELECT s.Student_ID, s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name,
       d.Department_Name, v.record_type, v.title, o.Organization_Name, v.achievement_date, v.hours
FROM V_Approved_Achievements v
JOIN Students s ON v.Student_ID = s.Student_ID
JOIN Departments d ON s.Department_ID = d.Department_ID
JOIN Organizations o ON v.Organization_ID = o.Organization_ID
WITH READ ONLY;

PROMPT === VIEW 3: approved projects for the CV ===
CREATE OR REPLACE VIEW V_CV_Projects AS
SELECT m.Student_ID, p.Project_Title, t.Project_Type_Name, m.Member_Role,
       p.Project_End_Date, p.Project_Report_Or_Ref
FROM Project_Members m
JOIN Projects p ON m.Project_ID = p.Project_ID
JOIN Project_Types t ON p.Project_Type_ID = t.Project_Type_ID
WHERE UPPER(p.Project_Status) = 'APPROVED'
WITH READ ONLY;

PROMPT === Q18: diploma supplement for student 202301 ===
SELECT record_type, title, Organization_Name, achievement_date, hours
FROM V_Diploma_Supplement
WHERE Student_ID = 202301
ORDER BY achievement_date;

PROMPT === Q19: CV projects for student 202302 ===
SELECT Project_Title, Project_Type_Name, Member_Role
FROM V_CV_Projects
WHERE Student_ID = 202302;

PROMPT === Q20: stored hours compared with calculated hours ===
SELECT s.Student_ID, s.Student_Total_Approved_Hours AS stored_hours, NVL(SUM(v.hours), 0) AS calculated_hours
FROM Students s
LEFT JOIN V_Approved_Achievements v ON s.Student_ID = v.Student_ID
GROUP BY s.Student_ID, s.Student_Total_Approved_Hours
HAVING s.Student_Total_Approved_Hours <> NVL(SUM(v.hours), 0)
ORDER BY s.Student_ID;

PROMPT === SEQUENCES (run the CREATE statements once only) ===
CREATE SEQUENCE seq_organization_id START WITH 5 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_activity_id START WITH 725 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_certificate_id START WITH 804 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_internship_id START WITH 903 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_approval_log_id START WITH 1004 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_project_id START WITH 504 INCREMENT BY 1 NOCACHE NOCYCLE;

PROMPT === Sequence test (rolled back) ===
INSERT INTO Organizations (Organization_ID, Organization_Name, Organization_Type)
VALUES (seq_organization_id.NEXTVAL, 'Test Organization', 'Test');
SELECT seq_organization_id.CURRVAL AS new_id FROM dual;
ROLLBACK;
