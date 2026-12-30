PROMPT === VIEW 1: approved achievements only ===
CREATE OR REPLACE VIEW V_Approved_Achievements AS
SELECT x.Student_ID, s.Student_First_Name || ' ' || s.Student_Last_Name AS full_name,
       x.record_type, x.Organization_ID, x.title, x.achievement_date, x.hours
FROM (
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
) x
JOIN Students s ON x.Student_ID = s.Student_ID
WITH READ ONLY;

PROMPT === VIEW 2: diploma supplement ===
CREATE OR REPLACE VIEW V_Diploma_Supplement AS
SELECT v.Student_ID, v.record_type, v.title, o.Organization_Name,
       CAST(NULL AS VARCHAR2(100)) AS member_role, v.achievement_date, v.hours
FROM V_Approved_Achievements v
JOIN Organizations o ON v.Organization_ID = o.Organization_ID
UNION ALL
SELECT Student_ID, 'Project', Project_Title, NULL,
       Member_Role, Project_End_Date, NULL
FROM V_CV_Projects
WITH READ ONLY;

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


PROMPT === INDEX 1: students by department ===
CREATE INDEX STUDENT_DEPT_IDX
ON Students (Department_ID);

PROMPT === INDEX 2: activities by student ===
CREATE INDEX ACTIVITY_STUDENT_IDX
ON Activities (Student_ID);

PROMPT === INDEX 3: certifications by student ===
CREATE INDEX CERT_STUDENT_IDX
ON Certifications (Student_ID);