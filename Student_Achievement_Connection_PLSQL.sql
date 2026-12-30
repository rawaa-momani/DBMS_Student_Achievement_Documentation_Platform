SET SERVEROUTPUT ON

PROMPT === CURSOR: students with departments ===
DECLARE
    V_ID   NUMBER;
    V_NAME VARCHAR2(50);
    V_DEPT VARCHAR2(100);
    CURSOR STUDENT_CUR IS
        SELECT S.Student_ID, S.Student_First_Name, D.Department_Name
        FROM Students S, Departments D
        WHERE S.Department_ID = D.Department_ID;
BEGIN
    OPEN STUDENT_CUR;
    LOOP
        FETCH STUDENT_CUR INTO V_ID, V_NAME, V_DEPT;
        EXIT WHEN STUDENT_CUR%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(V_ID || ' ' || V_NAME || ' ' || V_DEPT);
    END LOOP;
    CLOSE STUDENT_CUR;
END;
/

PROMPT === PROCEDURE: Approve_Activity ===
CREATE OR REPLACE PROCEDURE Approve_Activity
(P_Activity_ID IN NUMBER, P_Supervisor_ID IN NUMBER)
IS
BEGIN
    UPDATE Activities SET Activity_Status = 'Approved'
    WHERE Activity_ID = P_Activity_ID AND UPPER(Activity_Status) = 'PENDING';
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Activity not found or not pending');
    END IF;
    UPDATE Approval_Logs SET Supervisor_ID = P_Supervisor_ID
    WHERE Approval_Logs_Record_Type = 'ACTIVITY'
      AND Approval_Logs_Record_ID = P_Activity_ID
      AND Supervisor_ID IS NULL;
END;
/

PROMPT === PROCEDURE: Find_Student_Hours ===
CREATE OR REPLACE PROCEDURE Find_Student_Hours (P_Student_ID IN NUMBER)
IS
    V_Hours NUMBER;
BEGIN
    SELECT NVL(SUM(hours), 0)
    INTO V_Hours
    FROM V_Approved_Achievements
    WHERE Student_ID = P_Student_ID;
    DBMS_OUTPUT.PUT_LINE('Total Approved Hours = ' || V_Hours);
END;
/

PROMPT === Test the procedure ===
EXEC Find_Student_Hours(202301);

PROMPT === PROCEDURE:Submit_Activity ===
-- As the project owner
CREATE OR REPLACE PROCEDURE Submit_Activity
(P_Student IN NUMBER, P_Type IN NUMBER, P_Org IN NUMBER, P_Title IN VARCHAR2,
 P_Start IN DATE, P_End IN DATE, P_Hours IN NUMBER, P_Ref IN VARCHAR2)
IS
BEGIN
    INSERT INTO Activities VALUES (seq_activity_id.NEXTVAL, P_Type, P_Student, P_Org,
        P_Title, NULL, P_Start, P_End, P_Hours, P_Ref, 'Pending');
END;
/
-- As SYSTEM
CREATE ROLE role_student;
CREATE ROLE role_supervisor;
CREATE ROLE role_dean;
-- As the project owner
GRANT SELECT ON V_Diploma_Supplement TO role_dean;
GRANT SELECT ON Approval_Logs TO role_dean;
GRANT EXECUTE ON Submit_Activity TO role_student;
GRANT SELECT ON Activities TO role_supervisor;
GRANT EXECUTE ON Approve_Activity TO role_supervisor;

PROMPT === FUNCTION: Get_Student_Hours ===
CREATE OR REPLACE FUNCTION Get_Student_Hours (V_Student_ID IN NUMBER)
RETURN NUMBER
IS
    V_Hours NUMBER;
BEGIN
    SELECT NVL(SUM(hours), 0)
    INTO V_Hours
    FROM V_Approved_Achievements
    WHERE Student_ID = V_Student_ID;
    RETURN V_Hours;
END;
/

PROMPT === Test the function ===
BEGIN
    DBMS_OUTPUT.PUT_LINE('Total Approved Hours = ' || Get_Student_Hours(202301));
END;
/

PROMPT === PACKAGE: STUDENT_PKG ===
CREATE OR REPLACE PACKAGE STUDENT_PKG
IS
    PROCEDURE Find_Student_Hours (P_Student_ID IN NUMBER);
    FUNCTION Get_Student_Hours (P_Student_ID IN NUMBER) RETURN NUMBER;
END STUDENT_PKG;
/

PROMPT === PACKAGE BODY: STUDENT_PKG ===
CREATE OR REPLACE PACKAGE BODY STUDENT_PKG
IS
    PROCEDURE Find_Student_Hours (P_Student_ID IN NUMBER)
    IS
        V_Hours NUMBER;
    BEGIN
        SELECT NVL(SUM(hours), 0)
        INTO V_Hours
        FROM V_Approved_Achievements
        WHERE Student_ID = P_Student_ID;
        DBMS_OUTPUT.PUT_LINE('Total Approved Hours = ' || V_Hours);
    END Find_Student_Hours;

    FUNCTION Get_Student_Hours (P_Student_ID IN NUMBER) RETURN NUMBER
    IS
        V_Hours NUMBER;
    BEGIN
        SELECT NVL(SUM(hours), 0)
        INTO V_Hours
        FROM V_Approved_Achievements
        WHERE Student_ID = P_Student_ID;
        RETURN V_Hours;
    END Get_Student_Hours;
END STUDENT_PKG;
/

PROMPT === Test the procedure and package ===
EXEC Find_Student_Hours(202301);
EXEC STUDENT_PKG.Find_Student_Hours(202301);
SELECT STUDENT_PKG.Get_Student_Hours(202301) FROM dual;