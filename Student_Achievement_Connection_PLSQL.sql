


CREATE INDEX STUDENT_DEPT_IDX
ON STUDENTS (DEPARTMENT_ID);


CREATE INDEX ACTIVITY_STUDENT_IDX
ON ACTIVITIES (STUDENT_ID);


CREATE INDEX CERT_STUDENT_IDX
ON CERTIFICATIONS (STUDENT_ID);  


SET SERVEROUTPUT ON;

DECLARE

    V_ID NUMBER;
    V_NAME VARCHAR2(50);
    V_DEPT VARCHAR2(100);

    CURSOR STUDENT_CUR IS
        SELECT S.STUDENT_ID,
               S.STUDENT_FIRST_NAME,
               D.DEPARTMENT_NAME
        FROM STUDENTS S, DEPARTMENTS D
        WHERE S.DEPARTMENT_ID = D.DEPARTMENT_ID;
BEGIN
    OPEN STUDENT_CUR;
    LOOP

        FETCH STUDENT_CUR INTO V_ID, V_NAME, V_DEPT;
        EXIT WHEN STUDENT_CUR%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(V_ID || ' ' || V_NAME || ' ' || V_DEPT );
    END LOOP;
    CLOSE STUDENT_CUR;
END;
/



CREATE OR REPLACE PROCEDURE Find_Student_Hours
(P_Student_ID IN NUMBER)

IS
    V_Hours NUMBER;

BEGIN

    SELECT NVL(SUM(Hours), 0)
INTO V_Hours
FROM V_Approved_Achievements
WHERE Student_ID = P_Student_ID;

 DBMS_OUTPUT.PUT_LINE('Total Approved Hours = ' || V_Hours);

END;
/

CREATE OR REPLACE FUNCTION Get_Student_Hours
(V_Student_ID IN NUMBER)

RETURN NUMBER
IS
    V_Hours NUMBER;

BEGIN

    SELECT NVL(SUM(Hours), 0)
INTO V_Hours
FROM V_Approved_Achievements
WHERE Student_ID = V_Student_ID;

    RETURN V_Hours;
END;
/

BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Total Approved Hours = ' ||
        Get_Student_Hours(202301)
    );
END;
/

CREATE OR REPLACE PACKAGE STUDENT_PKG
IS

    PROCEDURE Find_Student_Hours
    (P_Student_ID IN NUMBER);

    FUNCTION Get_Student_Hours
    (P_Student_ID IN NUMBER)
    RETURN NUMBER;

END STUDENT_PKG;
/


CREATE OR REPLACE PACKAGE BODY STUDENT_PKG
IS

    PROCEDURE Find_Student_Hours
    (P_Student_ID IN NUMBER)
     IS
     V_Hours NUMBER;
    BEGIN
 
SELECT NVL(SUM(Hours), 0)
INTO V_Hours
FROM V_Approved_Achievements
WHERE Student_ID = P_Student_ID;     
 DBMS_OUTPUT.PUT_LINE('Total Approved Hours = ' || V_Hours );

 END Find_Student_Hours;


    FUNCTION Get_Student_Hours
    (P_Student_ID IN NUMBER)

    RETURN NUMBER
    IS
    V_Hours NUMBER;
   BEGIN

 SELECT NVL(SUM(Hours), 0)
INTO V_Hours
FROM V_Approved_Achievements
WHERE Student_ID = P_Student_ID;
RETURN V_Hours;

 END Get_Student_Hours;

END STUDENT_PKG;
/


