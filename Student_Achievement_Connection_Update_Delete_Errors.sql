SET SERVEROUTPUT ON
SET AUTOCOMMIT OFF
SET LINESIZE 200

PROMPT === UPDATE 1: approve a pending activity ===
UPDATE Activities SET Activity_Status = 'Approved' WHERE Activity_ID = 703;

PROMPT === UPDATE 2: change a supervisor email ===
UPDATE Supervisors SET Supervisor_Email = 'b.alkhatib@uni.edu.jo'
WHERE Supervisor_ID = 101;

PROMPT === UPDATE 3: change a student email ===
UPDATE Students SET Student_Email = 'lama.new@uni.edu.jo' WHERE Student_ID = 202302;

PROMPT === UPDATE 4: change a member role ===
UPDATE Project_Members SET Member_Role = 'Backend Developer' WHERE Project_ID = 501 AND Student_ID = 202306;

PROMPT === UPDATE 5: finish a project ===
UPDATE Projects SET Project_Status = 'Approved' WHERE Project_ID = 501;

PROMPT === DELETE 1: remove a project member ===
DELETE FROM Project_Members WHERE Project_ID = 503 AND Student_ID = 202304;

PROMPT === DELETE 2: remove a pending approval log ===
DELETE FROM Approval_Logs WHERE Approval_Logs_ID = 1003;

PROMPT === DELETE 3: remove a certificate ===
DELETE FROM Certifications WHERE Certificate_ID = 802;

PROMPT === DELETE 4: remove an internship ===
DELETE FROM Internships WHERE Internship_ID = 902;

PROMPT === DELETE 5: remove all activities of one student ===
DELETE FROM Activities WHERE Student_ID = 202302;

PROMPT === ERROR 1: CHECK violation (expect ORA-02290) ===
INSERT INTO Departments (Department_ID, Department_Name) VALUES (5, 'ARCHITECTURE');

PROMPT === ERROR 2: FOREIGN KEY on INSERT (expect ORA-02291) ===
INSERT INTO Students (Student_ID, Student_First_Name, Department_ID) VALUES (202599, 'Test', 99);

PROMPT === ERROR 3: FOREIGN KEY on DELETE (expect ORA-02292) ===
DELETE FROM Activity_Types WHERE Activity_Type_ID = 1;

PROMPT === ERROR 4: duplicate PRIMARY KEY (expect ORA-00001) ===
INSERT INTO Students (Student_ID, Student_First_Name, Department_ID) VALUES (202301, 'Test', 1);

PROMPT === Undo all changes ===
ROLLBACK;
