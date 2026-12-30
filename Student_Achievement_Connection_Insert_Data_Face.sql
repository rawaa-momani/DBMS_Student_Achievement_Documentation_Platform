--------------------------------------------------
-- 1. DEPARTMENTS (4 أقسام)
--------------------------------------------------
SET DEFINE OFF;

INSERT INTO Departments (Department_ID, Department_Name)
VALUES (1, 'SOFTWARE ENGINEERING');

INSERT INTO Departments (Department_ID, Department_Name)
VALUES (2, 'COMPUTER SCIENCE');

INSERT INTO Departments (Department_ID, Department_Name)
VALUES (3, 'DATA SCIENCE AND ARTIFICIAL INTELLIGENCE');

INSERT INTO Departments (Department_ID, Department_Name)
VALUES (4, 'CYBERSECURITY AND CLOUD COMPUTING');

--------------------------------------------------
-- 2. ORGANIZATIONS (4 جهات)
--------------------------------------------------
INSERT INTO Organizations (Organization_ID, Organization_Name, Organization_Type)
VALUES (1, 'IEEE Student Branch', 'Academic Society');

INSERT INTO Organizations (Organization_ID, Organization_Name, Organization_Type)
VALUES (2, 'Cisco Networking Academy', 'Tech Academy');

INSERT INTO Organizations (Organization_ID, Organization_Name, Organization_Type)
VALUES (3, 'Step by Step Academy', 'Training Center');

INSERT INTO Organizations (Organization_ID, Organization_Name, Organization_Type)
VALUES (4, 'Jordanian IT Association', 'Professional Body');

--------------------------------------------------
-- 3. ACTIVITY_TYPES (أنواع الأنشطة)
--------------------------------------------------
INSERT INTO Activity_Types (Activity_Type_ID, Activity_Type_Name)
VALUES (1, 'WORKSHOP');

INSERT INTO Activity_Types (Activity_Type_ID, Activity_Type_Name)
VALUES (2, 'TRAINING COURSE');

INSERT INTO Activity_Types
VALUES (4, 'Volunteering');

INSERT INTO Activity_Types 
VALUES (5, 'Community Participation');
--------------------------------------------------
-- 4. STUDENTS (25 طالباً)
--------------------------------------------------
INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202301, 'Rawaa', 'Mohammad', 'Al-Momani', 'rawaa.momani@uni.edu.jo', 2023, 45, 1, 'rawaa.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202302, 'Lama', 'Tariq', 'Al-Khaled', 'lama.khaled@uni.edu.jo', 2023, 30, 1, 'lama.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202303, 'Yaquen', 'Sami', 'Al-Zoubi', 'yaquen.zoubi@uni.edu.jo', 2023, 60, 1, 'yaquen.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202304, 'Sidra', 'Hassan', 'Al-Omari', 'sidra.omari@uni.edu.jo', 2023, 20, 1, 'sidra.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202305, 'Maysam', 'Khaled', 'Al-Ahmad', 'maysam.ahmad@uni.edu.jo', 2023, 50, 2, 'maysam.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202306, 'Malak', 'Ibrahim', 'Al-Syouf', 'malak.syouf@uni.edu.jo', 2023, 40, 2, 'malak.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202307, 'Heba', 'Mahmoud', 'Ramadan', 'heba.ramadan@uni.edu.jo', 2023, 35, 2, 'heba.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202308, 'Zaid', 'Omar', 'Al-Nabulsi', 'zaid.nabulsi@uni.edu.jo', 2023, 55, 3, 'zaid.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202309, 'Rami', 'Yousef', 'Al-Bitar', 'rami.bitar@uni.edu.jo', 2023, 25, 3, 'rami.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202310, 'Noor', 'Adnan', 'Al-Haddad', 'noor.haddad@uni.edu.jo', 2023, 70, 4, 'noor.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202401, 'Dana', 'Faisal', 'Al-Qudah', 'dana.qudah@uni.edu.jo', 2024, 15, 1, 'dana.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202402, 'Leen', 'Walid', 'Al-Shawabkeh', 'leen.shawabkeh@uni.edu.jo', 2024, 25, 1, 'leen.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202403, 'Tala', 'Basem', 'Al-Masri', 'tala.masri@uni.edu.jo', 2024, 30, 2, 'tala.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202404, 'Farah', 'Majed', 'Al-Khatib', 'farah.khatib@uni.edu.jo', 2024, 10, 2, 'farah.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202405, 'Aya', 'Nabil', 'Al-Smadi', 'aya.smadi@uni.edu.jo', 2024, 40, 3, 'aya.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202406, 'Hala', 'Ziad', 'Al-Jundi', 'hala.jundi@uni.edu.jo', 2024, 20, 3, 'hala.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202407, 'Bayan', 'Rami', 'Al-Faris', 'bayan.faris@uni.edu.jo', 2024, 35, 4, 'bayan.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202408, 'Joud', 'Samer', 'Al-Tarawneh', 'joud.tarawneh@uni.edu.jo', 2024, 45, 4, 'joud.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202409, 'Omar', 'Ali', 'Al-Saadi', 'omar.saadi@uni.edu.jo', 2024, 30, 1, 'omar.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202410, 'Yazan', 'Hani', 'Al-Mansoor', 'yazan.mansoor@uni.edu.jo', 2024, 50, 2, 'yazan.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202501, 'Marah', 'Kamal', 'Al-Dabbas', 'marah.dabbas@uni.edu.jo', 2025, 12, 1, 'marah.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202502, 'Sama', 'Raed', 'Al-Rousan', 'sama.rousan@uni.edu.jo', 2025, 18, 2, 'sama.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202503, 'Kinan', 'Fadi', 'Al-Gharib', 'kinan.gharib@uni.edu.jo', 2025, 22, 3, 'kinan.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202504, 'Layan', 'Imad', 'Al-Faqih', 'layan.faqih@uni.edu.jo', 2025, 15, 4, 'layan.png');

INSERT INTO Students (Student_ID, Student_First_Name, Student_Middle_Name, Student_Last_Name, Student_Email, Student_Enrollment_Year, Student_Total_Approved_Hours, Department_ID, Student_Profile_Image)
VALUES (202505, 'Salma', 'Amer', 'Al-Awamleh', 'salma.awamleh@uni.edu.jo', 2025, 28, 1, 'salma.png');

UPDATE Students SET Student_Total_Approved_Hours = 120 WHERE Student_ID = 202303;

UPDATE Students SET Student_Total_Approved_Hours = 100 WHERE Student_ID = 202307;
--------------------------------------------------
-- 5. SUPERVISORS (4 مشرفين)
--------------------------------------------------
INSERT INTO Supervisors (Supervisor_ID, Supervisor_First_Name, Supervisor_Middle_Name, Supervisor_Last_Name, Supervisor_Email, Department_ID)
VALUES (101, 'Bilal', 'Ahmad', 'Al-Khatib', 'b.khatib@uni.edu.jo', 1);

INSERT INTO Supervisors (Supervisor_ID, Supervisor_First_Name, Supervisor_Middle_Name, Supervisor_Last_Name, Supervisor_Email, Department_ID)
VALUES (102, 'Huda', 'Mohammad', 'Al-Salem', 'h.salem@uni.edu.jo', 2);

INSERT INTO Supervisors (Supervisor_ID, Supervisor_First_Name, Supervisor_Middle_Name, Supervisor_Last_Name, Supervisor_Email, Department_ID)
VALUES (103, 'Tariq', 'Saleh', 'Al-Majali', 't.majali@uni.edu.jo', 3);

INSERT INTO Supervisors (Supervisor_ID, Supervisor_First_Name, Supervisor_Middle_Name, Supervisor_Last_Name, Supervisor_Email, Department_ID)
VALUES (104, 'Rana', 'Yousef', 'Al-Obeidat', 'r.obeidat@uni.edu.jo', 4);

--------------------------------------------------
-- 6. ACTIVITIES ( أنشطة)
--------------------------------------------------
INSERT INTO Activities (Activity_ID, Activity_Type_ID, Student_ID, Organization_ID, Activity_Title, Activity_Description, Activity_Start_Date, Activity_End_Date, Activity_Hours, Activity_Certificate_Ref, Activity_Status)
VALUES (701, 1, 202301, 1, 'Technical Workshop Coordination', 'Organizing student tech sessions', DATE '2026-07-05', DATE '2026-07-10', 15, 'CERT-ACT-701', 'Approved');

INSERT INTO Activities (Activity_ID, Activity_Type_ID, Student_ID, Organization_ID, Activity_Title, Activity_Description, Activity_Start_Date, Activity_End_Date, Activity_Hours, Activity_Certificate_Ref, Activity_Status)
VALUES (702, 2, 202302, 3, 'Full Stack Web Training', 'Hands-on web development sessions', DATE '2026-06-15', DATE '2026-09-15', 30, 'CERT-ACT-702', 'Approved');

INSERT INTO Activities (Activity_ID, Activity_Type_ID, Student_ID, Organization_ID, Activity_Title, Activity_Description, Activity_Start_Date, Activity_End_Date, Activity_Hours, Activity_Certificate_Ref, Activity_Status)
VALUES (703, 1, 202305, 4, 'Career Readiness Workshop', 'Resume and interview prep session', DATE '2026-10-01', DATE '2026-10-02', 8, 'CERT-ACT-703', 'Pending');

INSERT INTO Activities 
VALUES (704, 1, 202304, 1, 'Problem Solving Workshop', 'Simulated test record', DATE '2026-03-01', DATE '2026-03-06', 20, 'CERT-ACT-704', 'Approved');

INSERT INTO Activities 
VALUES (705, 2, 202305, 3, 'Web Development Course', 'Simulated test record', DATE '2026-03-10', DATE '2026-03-15', 50, 'CERT-ACT-705', 'Approved');

INSERT INTO Activities 
VALUES (706, 1, 202306, 4, 'Career Skills Workshop', 'Simulated test record', DATE '2026-03-19', DATE '2026-03-24', 40, 'CERT-ACT-706', 'Approved');

INSERT INTO Activities 
VALUES (707, 2, 202308, 2, 'Networking Basics Course', 'Simulated test record', DATE '2026-03-28', DATE '2026-04-02', 30, 'CERT-ACT-707', 'Approved');

INSERT INTO Activities 
VALUES (708, 1, 202309, 1, 'Problem Solving Workshop', 'Simulated test record', DATE '2026-04-06', DATE '2026-04-11', 25, 'CERT-ACT-708', 'Approved');

INSERT INTO Activities 
VALUES (709, 2, 202310, 3, 'Web Development Course', 'Simulated test record', DATE '2026-04-15', DATE '2026-04-20', 70, 'CERT-ACT-709', 'Approved');

INSERT INTO Activities 
VALUES (710, 1, 202401, 4, 'Career Skills Workshop', 'Simulated test record', DATE '2026-04-24', DATE '2026-04-29', 15, 'CERT-ACT-710', 'Approved');

INSERT INTO Activities 
VALUES (711, 2, 202402, 2, 'Networking Basics Course', 'Simulated test record', DATE '2026-05-03', DATE '2026-05-08', 25, 'CERT-ACT-711', 'Approved');

INSERT INTO Activities 
VALUES (712, 1, 202403, 1, 'Problem Solving Workshop', 'Simulated test record', DATE '2026-05-12', DATE '2026-05-17', 30, 'CERT-ACT-712', 'Approved');

INSERT INTO Activities 
VALUES (713, 2, 202404, 3, 'Web Development Course', 'Simulated test record', DATE '2026-05-21', DATE '2026-05-26', 10, 'CERT-ACT-713', 'Approved');

INSERT INTO Activities 
VALUES (714, 1, 202405, 4, 'Career Skills Workshop', 'Simulated test record', DATE '2026-05-30', DATE '2026-06-04', 40, 'CERT-ACT-714', 'Approved');

INSERT INTO Activities 
VALUES (715, 2, 202406, 2, 'Networking Basics Course', 'Simulated test record', DATE '2026-06-08', DATE '2026-06-13', 20, 'CERT-ACT-715', 'Approved');

INSERT INTO Activities 
VALUES (716, 1, 202407, 1, 'Problem Solving Workshop', 'Simulated test record', DATE '2026-06-17', DATE '2026-06-22', 35, 'CERT-ACT-716', 'Approved');

INSERT INTO Activities 
VALUES (717, 2, 202408, 3, 'Web Development Course', 'Simulated test record', DATE '2026-06-26', DATE '2026-07-01', 45, 'CERT-ACT-717', 'Approved');

INSERT INTO Activities 
VALUES (718, 1, 202409, 4, 'Career Skills Workshop', 'Simulated test record', DATE '2026-07-05', DATE '2026-07-10', 30, 'CERT-ACT-718', 'Approved');

INSERT INTO Activities 
VALUES (719, 2, 202410, 2, 'Networking Basics Course', 'Simulated test record', DATE '2026-07-14', DATE '2026-07-19', 50, 'CERT-ACT-719', 'Approved');

INSERT INTO Activities 
VALUES (720, 1, 202501, 1, 'Problem Solving Workshop', 'Simulated test record', DATE '2026-07-23', DATE '2026-07-28', 12, 'CERT-ACT-720', 'Approved');

INSERT INTO Activities 
VALUES (721, 2, 202502, 3, 'Web Development Course', 'Simulated test record', DATE '2026-08-01', DATE '2026-08-06', 18, 'CERT-ACT-721', 'Approved');

INSERT INTO Activities 
VALUES (722, 1, 202503, 4, 'Career Skills Workshop', 'Simulated test record', DATE '2026-08-10', DATE '2026-08-15', 22, 'CERT-ACT-722', 'Approved');

INSERT INTO Activities 
VALUES (723, 2, 202504, 2, 'Networking Basics Course', 'Simulated test record', DATE '2026-08-19', DATE '2026-08-24', 15, 'CERT-ACT-723', 'Approved');

INSERT INTO Activities 
VALUES (724, 1, 202505, 1, 'Problem Solving Workshop', 'Simulated test record', DATE '2026-08-28', DATE '2026-09-02', 28, 'CERT-ACT-724', 'Approved');
--------------------------------------------------
-- 7. CERTIFICATIONS (3 شهادات)
--------------------------------------------------
INSERT INTO Certifications (Certificate_ID, Student_ID, Organization_ID, Certificate_Name, Certificate_Credential_Code, Certificate_Issue_Date, Certificate_Expiry_Date, Certificate_Equivalent_Hours, Certificate_Status)
VALUES (801, 202301, 2, 'Data Analytics Essentials', 'CSCO-DA-2026-01', DATE '2026-07-20', NULL, 20, 'Approved');

INSERT INTO Certifications (Certificate_ID, Student_ID, Organization_ID, Certificate_Name, Certificate_Credential_Code, Certificate_Issue_Date, Certificate_Expiry_Date, Certificate_Equivalent_Hours, Certificate_Status)
VALUES (802, 202301, 2, 'HTML Essentials', 'CSCO-HT-2026-02', DATE '2026-11-10', NULL, 10, 'Approved');

INSERT INTO Certifications (Certificate_ID, Student_ID, Organization_ID, Certificate_Name, Certificate_Credential_Code, Certificate_Issue_Date, Certificate_Expiry_Date, Certificate_Equivalent_Hours, Certificate_Status)
VALUES (803, 202308, 2, 'Introduction to Data Science', 'CSCO-DS-2026-03', DATE '2026-08-18', DATE '2029-08-18', 25, 'Approved');
--------------------------------------------------
-- 8. INTERNSHIPS (تدريبان)
--------------------------------------------------
INSERT INTO Internships (Internship_ID, Student_ID, Organization_ID, Internship_Role_Title, Internship_Start_Date, Internship_End_Date, Internship_Hours, Internship_Completion_Ref, Internship_Status)
VALUES (901, 202303, 4, 'Junior Software Intern', DATE '2026-07-01', DATE '2026-08-31', 120, 'LTR-INT-901', 'Approved');

INSERT INTO Internships (Internship_ID, Student_ID, Organization_ID, Internship_Role_Title, Internship_Start_Date, Internship_End_Date, Internship_Hours, Internship_Completion_Ref, Internship_Status)
VALUES (902, 202307, 3, 'Database & QA Intern', DATE '2026-08-01', DATE '2026-09-30', 100, 'LTR-INT-902', 'Approved');

--------------------------------------------------
-- 9. APPROVAL_LOGS (3 سجلات اعتماد)
--------------------------------------------------
INSERT INTO Approval_Logs (Approval_Logs_ID, Supervisor_ID, Approval_Logs_Record_Type, Approval_Logs_Record_ID, Approval_Logs_Decision, Approval_Logs_Remarks, Approval_Logs_Reviewed_AT)
VALUES (1001, 101, 'CERTIFICATION', 801, 'APPROVED', 'Verified badge and score', DATE '2026-07-22');

INSERT INTO Approval_Logs (Approval_Logs_ID, Supervisor_ID, Approval_Logs_Record_Type, Approval_Logs_Record_ID, Approval_Logs_Decision, Approval_Logs_Remarks, Approval_Logs_Reviewed_AT)
VALUES (1002, 102, 'ACTIVITY', 702, 'APPROVED', 'Completed training hours', DATE '2026-09-18');

INSERT INTO Approval_Logs (Approval_Logs_ID, Supervisor_ID, Approval_Logs_Record_Type, Approval_Logs_Record_ID, Approval_Logs_Decision, Approval_Logs_Remarks, Approval_Logs_Reviewed_AT)
VALUES (1003, 101, 'ACTIVITY', 703, 'PENDING', 'Awaiting attendance sheet', DATE '2026-10-03');

--------------------------------------------------
-- 10. COURSES (4 مواد دراسية)
--------------------------------------------------
INSERT INTO Courses (Course_Code, Course_Name, Department_ID)
VALUES ('SE301', 'Software Engineering', 1);

INSERT INTO Courses (Course_Code, Course_Name, Department_ID)
VALUES ('DB302', 'Database Management Systems', 1);

INSERT INTO Courses (Course_Code, Course_Name, Department_ID)
VALUES ('CS204', 'Data Structures and Algorithms', 2);

INSERT INTO Courses (Course_Code, Course_Name, Department_ID)
VALUES ('AI305', 'Machine Learning Basics', 3);

--------------------------------------------------
-- 11. PROJECT_TYPES (أنواع المشاريع)
--------------------------------------------------
INSERT INTO Project_Types (Project_Type_ID, Project_Type_Name)
VALUES (1, 'PBL');

INSERT INTO Project_Types (Project_Type_ID, Project_Type_Name)
VALUES (2, 'MAJOR PROJECT');

--------------------------------------------------
-- 12. PROJECTS (3 مشاريع)
--------------------------------------------------
INSERT INTO Projects (Project_ID, Project_Type_ID, Course_Code, Department_ID, Project_Title, Project_Start_Date, Project_End_Date, Project_Status, Project_Report_Or_Ref)
VALUES (501, 1, 'DB302', 1, 'Student Achievement Tracking DB', DATE '2026-09-01', DATE '2026-12-15', 'In Progress', 'https://github.com/team/student-achievement-db');

INSERT INTO Projects (Project_ID, Project_Type_ID, Course_Code, Department_ID, Project_Title, Project_Start_Date, Project_End_Date, Project_Status, Project_Report_Or_Ref)
VALUES (502, 1, 'SE301', 1, 'Smart Campus Events Portal', DATE '2026-06-10', DATE '2026-08-20', 'Approved', 'https://github.com/team/smart-campus-events');

INSERT INTO Projects (Project_ID, Project_Type_ID, Course_Code, Department_ID, Project_Title, Project_Start_Date, Project_End_Date, Project_Status, Project_Report_Or_Ref)
VALUES (503, 2, 'AI305', 3, 'IT Job Market Analytics System', DATE '2026-09-15', DATE '2027-05-01', 'In Progress', 'https://github.com/team/it-job-analytics');

--------------------------------------------------
-- 13. PROJECT_MEMBERS (7 أعضاء مشاريع)
--------------------------------------------------
INSERT INTO Project_Members (Project_ID, Student_ID, Member_Role)
VALUES (501, 202301, 'Team Lead & DB Designer');

INSERT INTO Project_Members (Project_ID, Student_ID, Member_Role)
VALUES (501, 202306, 'SQL Developer');

INSERT INTO Project_Members (Project_ID, Student_ID, Member_Role)
VALUES (501, 202307, 'Documentation & Testing');

INSERT INTO Project_Members (Project_ID, Student_ID, Member_Role)
VALUES (502, 202302, 'Frontend Developer');

INSERT INTO Project_Members (Project_ID, Student_ID, Member_Role)
VALUES (502, 202303, 'SRS & QA');

INSERT INTO Project_Members (Project_ID, Student_ID, Member_Role)
VALUES (503, 202304, 'Data Collector');

INSERT INTO Project_Members (Project_ID, Student_ID, Member_Role)
VALUES (503, 202305, 'Dashboard Analyst');


PROMPT === Add phone numbers (saved) ===
UPDATE Students
SET Student_Phone = '0790000' || SUBSTR(TO_CHAR(Student_ID), -3);

COMMIT;