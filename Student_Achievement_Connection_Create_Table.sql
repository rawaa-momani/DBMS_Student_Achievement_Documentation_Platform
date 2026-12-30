--------------------------------------------------
-- 1. DEPARTMENTS
--------------------------------------------------
CREATE TABLE Departments (
    Department_ID NUMBER PRIMARY KEY,
    Department_Name VARCHAR2(100),
        constraint ck_Department_Name_01 check ( upper( Department_Name)in('SOFTWARE ENGINEERING', 'COMPUTER SCIENCE','DATA SCIENCE AND ARTIFICIAL INTELLIGENCE','CYBERSECURITY AND CLOUD COMPUTING'))  );

--------------------------------------------------
-- 2. ORGANIZATIONS
--------------------------------------------------
CREATE TABLE Organizations (
    Organization_ID NUMBER PRIMARY KEY,
    Organization_Name VARCHAR2(150),
    Organization_Type VARCHAR2(100) );

--------------------------------------------------
-- 3. ACTIVITY_TYPES
--------------------------------------------------
CREATE TABLE Activity_Types (
    Activity_Type_ID NUMBER PRIMARY KEY,
    Activity_Type_Name VARCHAR2(100),
    constraint ck_Activity_Type_02 check ( upper(Activity_Type_Name)in('WORKSHOP', 'TRAINING COURSE'))  );

--------------------------------------------------
-- 4. STUDENTS
--------------------------------------------------
CREATE TABLE Students (
    Student_ID NUMBER PRIMARY KEY,
    Student_First_Name VARCHAR2(50),
    Student_Middle_Name VARCHAR2(50),
    Student_Last_Name VARCHAR2(50),
    Student_Email VARCHAR2(150),
    Student_Enrollment_Year NUMBER,
    Student_Total_Approved_Hours NUMBER,
    Department_ID NUMBER,
    Student_Profile_Image VARCHAR2(500),

    CONSTRAINT fk_student_department_03
    FOREIGN KEY (Department_ID)
    REFERENCES Departments(Department_ID)
    
);

--------------------------------------------------
-- 5. SUPERVISORS
--------------------------------------------------
CREATE TABLE Supervisors (
    Supervisor_ID NUMBER PRIMARY KEY,
    Supervisor_First_Name VARCHAR2(50),
    Supervisor_Middle_Name VARCHAR2(50),
    Supervisor_Last_Name VARCHAR2(50),
    Supervisor_Email VARCHAR2(150),
    Department_ID NUMBER,

    CONSTRAINT fk_supervisor_department_04
    FOREIGN KEY (Department_ID)
    REFERENCES Departments(Department_ID)
);

--------------------------------------------------
-- 6. ACTIVITIES
--------------------------------------------------
CREATE TABLE Activities (
    Activity_ID NUMBER PRIMARY KEY,
    Activity_Type_ID NUMBER,
    Student_ID NUMBER,
    Organization_ID NUMBER,
    Activity_Title VARCHAR2(150),
    Activity_Description VARCHAR2(500),
    Activity_Start_Date DATE,
    Activity_End_Date DATE,
    Activity_Hours NUMBER,
    Activity_Certificate_Ref VARCHAR2(200),
    Activity_Status VARCHAR2(50),

    CONSTRAINT fk_activity_type_05
    FOREIGN KEY (Activity_Type_ID)
    REFERENCES Activity_Types(Activity_Type_ID),

    CONSTRAINT fk_activity_student_06
    FOREIGN KEY (Student_ID)
    REFERENCES Students(Student_ID),

    CONSTRAINT fk_activity_org_07
    FOREIGN KEY (Organization_ID)
    REFERENCES Organizations(Organization_ID)
);

--------------------------------------------------
-- 7. CERTIFICATIONS
--------------------------------------------------
CREATE TABLE Certifications (
    Certificate_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER,
    Organization_ID NUMBER,
    Certificate_Name VARCHAR2(150),
    Certificate_Credential_Code VARCHAR2(150),
    Certificate_Issue_Date DATE,
    Certificate_Expiry_Date DATE,
    Certificate_Equivalent_Hours NUMBER,
    Certificate_Status VARCHAR2(50),

    CONSTRAINT fk_cert_student_08
    FOREIGN KEY (Student_ID)
    REFERENCES Students(Student_ID),

    CONSTRAINT fk_cert_org_09
    FOREIGN KEY (Organization_ID)
    REFERENCES Organizations(Organization_ID)
);

--------------------------------------------------
-- 8. INTERNSHIPS
--------------------------------------------------
CREATE TABLE Internships (
    Internship_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER,
    Organization_ID NUMBER,
    Internship_Role_Title VARCHAR2(150),
    Internship_Start_Date DATE,
    Internship_End_Date DATE,
    Internship_Hours NUMBER,
    Internship_Completion_Ref VARCHAR2(200),
    Internship_Status VARCHAR2(50),

    CONSTRAINT fk_intern_student_10
    FOREIGN KEY (Student_ID)
    REFERENCES Students(Student_ID),

    CONSTRAINT fk_intern_org_11
    FOREIGN KEY (Organization_ID)
    REFERENCES Organizations(Organization_ID)
);

--------------------------------------------------
-- 9. APPROVAL_LOGS
--------------------------------------------------
CREATE TABLE Approval_Logs (
    Approval_Logs_ID NUMBER PRIMARY KEY,
    Supervisor_ID NUMBER,
    Approval_Logs_Record_Type VARCHAR2(100),
    Approval_Logs_Record_ID NUMBER,
    Approval_Logs_Decision VARCHAR2(50),
    Approval_Logs_Remarks VARCHAR2(500),
    Approval_Logs_Reviewed_AT DATE,

    CONSTRAINT fk_approval_supervisor_12
    FOREIGN KEY (Supervisor_ID)
    REFERENCES Supervisors(Supervisor_ID)
);

--------------------------------------------------
-- 10. COURSES
--------------------------------------------------
CREATE TABLE Courses (
    Course_Code VARCHAR2(20) PRIMARY KEY,
    Course_Name VARCHAR2(100),
    Department_ID NUMBER,

    CONSTRAINT fk_course_department_13
    FOREIGN KEY (Department_ID)
    REFERENCES Departments(Department_ID)
);

--------------------------------------------------
-- 11. PROJECT_TYPES
--------------------------------------------------
CREATE TABLE Project_Types (
    Project_Type_ID NUMBER PRIMARY KEY,
    Project_Type_Name VARCHAR2(100),
  constraint ck_Project_Type_14 check ( upper(Project_Type_Name)in('PBL', 'MAJOR PROJECT'))  

);

--------------------------------------------------
-- 12. PROJECTS
--------------------------------------------------
CREATE TABLE Projects (
    Project_ID NUMBER PRIMARY KEY,
    Project_Type_ID NUMBER,
    Course_Code VARCHAR2(20),
    Department_ID NUMBER,
    Project_Title VARCHAR2(200),
    Project_Start_Date DATE,
    Project_End_Date DATE,
    Project_Status VARCHAR2(50),
    Project_Report_Or_Ref VARCHAR2(500),

    CONSTRAINT fk_project_type_15
    FOREIGN KEY (Project_Type_ID)
    REFERENCES Project_Types(Project_Type_ID),

    CONSTRAINT fk_project_course_16
    FOREIGN KEY (Course_Code)
    REFERENCES Courses(Course_Code),

    CONSTRAINT fk_project_department_17
    FOREIGN KEY (Department_ID)
    REFERENCES Departments(Department_ID),

    CONSTRAINT chk_project_dates_18
    CHECK (
        Project_End_Date IS NULL
        OR Project_Start_Date IS NULL
        OR Project_End_Date >= Project_Start_Date
    )
);

--------------------------------------------------
-- 13. PROJECT_MEMBERS
--------------------------------------------------
CREATE TABLE Project_Members (
    Project_ID NUMBER,
    Student_ID NUMBER,
    Member_Role VARCHAR2(100),

    CONSTRAINT pk_project_members_19
    PRIMARY KEY (Project_ID, Student_ID),

    CONSTRAINT fk_member_project_20
    FOREIGN KEY (Project_ID)
    REFERENCES Projects(Project_ID),

    CONSTRAINT fk_member_student_21
    FOREIGN KEY (Student_ID)
    REFERENCES Students(Student_ID)
);
--------------------------------------------------
-- 14. ALTER TABLE
--------------------------------------------------
ALTER TABLE Students
ADD CONSTRAINT uq_student_email UNIQUE (Student_Email);

ALTER TABLE Certifications
ADD CONSTRAINT uq_cert_code UNIQUE (Certificate_Credential_Code);

ALTER TABLE Students
MODIFY Student_First_Name NOT NULL;

ALTER TABLE Activities
MODIFY Activity_Title NOT NULL;

ALTER TABLE Students
ADD Student_Phone VARCHAR2(20);

ALTER TABLE Activities ADD CONSTRAINT ck_activity_status
CHECK (UPPER(Activity_Status) IN ('PENDING','APPROVED','REJECTED'));

ALTER TABLE Certifications ADD CONSTRAINT ck_cert_status
CHECK (UPPER(Certificate_Status) IN ('PENDING','APPROVED','REJECTED'));

ALTER TABLE Internships ADD CONSTRAINT ck_intern_status
CHECK (UPPER(Internship_Status) IN ('PENDING','APPROVED','REJECTED'));

ALTER TABLE Activity_Types DROP CONSTRAINT ck_Activity_Type_02;

ALTER TABLE Activity_Types ADD CONSTRAINT ck_Activity_Type_02
CHECK (UPPER(Activity_Type_Name) IN
('WORKSHOP','TRAINING COURSE','VOLUNTEERING','COMMUNITY PARTICIPATION'));