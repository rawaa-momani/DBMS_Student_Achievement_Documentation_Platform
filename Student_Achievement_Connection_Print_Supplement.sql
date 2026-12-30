-- =====================================================
-- Print Diploma Supplement for one student
-- Output file: Diploma_Supplement.html
-- =====================================================

-- 1. Settings
SET DEFINE ON
SET VERIFY OFF
SET FEEDBACK OFF
SET PAGESIZE 1000

-- 2. Ask for the student number and start the HTML file
ACCEPT sid NUMBER PROMPT 'Student ID: '
SET MARKUP HTML ON SPOOL ON ENTMAP OFF
SPOOL Diploma_Supplement.html
PROMPT <h2>Diploma Supplement</h2>

-- 3. Student information
SELECT CASE WHEN Student_Profile_Image IS NOT NULL
       THEN '<img src="' || Student_Profile_Image || '" width="120">' END AS "Photo",
       s.Student_First_Name || ' ' || s.Student_Middle_Name || ' ' || s.Student_Last_Name AS "Name",
       s.Student_Email AS "Email", s.Student_Phone AS "Phone",
       d.Department_Name AS "Department", Get_Student_Hours(s.Student_ID) AS "Approved Hours"
FROM Students s JOIN Departments d ON s.Department_ID = d.Department_ID
WHERE s.Student_ID = &sid;

-- 4. Approved achievements and projects
SELECT record_type AS "Type", title AS "Title", Organization_Name AS "Organization",
       member_role AS "Role", achievement_date AS "Date", hours AS "Hours"
FROM V_Diploma_Supplement
WHERE Student_ID = &sid
ORDER BY record_type, achievement_date;

-- 5. Signature line, then close the file
PROMPT <br><p>Dean signature: ____________ &nbsp; Stamp: ____________ &nbsp; Date: ________</p>
SPOOL OFF
SET MARKUP HTML OFF
SET FEEDBACK ON