-- =====================================================
-- Student Achievement Documentation Platform - TRIGGERS
-- Run AFTER the Create Table, Insert and Select Queries scripts
-- (uses seq_approval_log_id from the Select Queries script)
-- =====================================================

PROMPT === 1. Update student hours: activities ===
CREATE OR REPLACE TRIGGER TRG_UPDATE_STUDENT_HOURS
AFTER INSERT OR DELETE OR UPDATE OF Activity_Status, Activity_Hours, Student_ID
ON Activities
FOR EACH ROW
BEGIN
    IF UPPER(:OLD.Activity_Status) = 'APPROVED' THEN
        UPDATE Students
        SET Student_Total_Approved_Hours = NVL(Student_Total_Approved_Hours, 0) - NVL(:OLD.Activity_Hours, 0)
        WHERE Student_ID = :OLD.Student_ID;
    END IF;
    IF UPPER(:NEW.Activity_Status) = 'APPROVED' THEN
        UPDATE Students
        SET Student_Total_Approved_Hours = NVL(Student_Total_Approved_Hours, 0) + NVL(:NEW.Activity_Hours, 0)
        WHERE Student_ID = :NEW.Student_ID;
    END IF;
END;
/

PROMPT === 2. Update student hours: certifications ===
CREATE OR REPLACE TRIGGER TRG_UPDATE_HOURS_CERT
AFTER INSERT OR DELETE OR UPDATE OF Certificate_Status, Certificate_Equivalent_Hours, Student_ID
ON Certifications
FOR EACH ROW
BEGIN
    IF UPPER(:OLD.Certificate_Status) = 'APPROVED' THEN
        UPDATE Students
        SET Student_Total_Approved_Hours = NVL(Student_Total_Approved_Hours, 0) - NVL(:OLD.Certificate_Equivalent_Hours, 0)
        WHERE Student_ID = :OLD.Student_ID;
    END IF;
    IF UPPER(:NEW.Certificate_Status) = 'APPROVED' THEN
        UPDATE Students
        SET Student_Total_Approved_Hours = NVL(Student_Total_Approved_Hours, 0) + NVL(:NEW.Certificate_Equivalent_Hours, 0)
        WHERE Student_ID = :NEW.Student_ID;
    END IF;
END;
/

PROMPT === 3. Update student hours: internships ===
CREATE OR REPLACE TRIGGER TRG_UPDATE_HOURS_INTERN
AFTER INSERT OR DELETE OR UPDATE OF Internship_Status, Internship_Hours, Student_ID
ON Internships
FOR EACH ROW
BEGIN
    IF UPPER(:OLD.Internship_Status) = 'APPROVED' THEN
        UPDATE Students
        SET Student_Total_Approved_Hours = NVL(Student_Total_Approved_Hours, 0) - NVL(:OLD.Internship_Hours, 0)
        WHERE Student_ID = :OLD.Student_ID;
    END IF;
    IF UPPER(:NEW.Internship_Status) = 'APPROVED' THEN
        UPDATE Students
        SET Student_Total_Approved_Hours = NVL(Student_Total_Approved_Hours, 0) + NVL(:NEW.Internship_Hours, 0)
        WHERE Student_ID = :NEW.Student_ID;
    END IF;
END;
/

PROMPT === 4. Check activity dates ===
CREATE OR REPLACE TRIGGER TRG_CHECK_ACTIVITY_DATES
BEFORE INSERT OR UPDATE ON Activities
FOR EACH ROW
BEGIN
    IF :NEW.Activity_End_Date < :NEW.Activity_Start_Date THEN
        RAISE_APPLICATION_ERROR(-20001, 'End date cannot be before start date');
    END IF;
END;
/

PROMPT === 5. Check internship dates ===
CREATE OR REPLACE TRIGGER TRG_CHECK_INTERNSHIP_DATES
BEFORE INSERT OR UPDATE ON Internships
FOR EACH ROW
BEGIN
    IF :NEW.Internship_End_Date < :NEW.Internship_Start_Date THEN
        RAISE_APPLICATION_ERROR(-20003, 'End date cannot be before start date');
    END IF;
END;
/

PROMPT === 6. Log activity status ===
CREATE OR REPLACE TRIGGER trg_log_activity_status
AFTER UPDATE OF Activity_Status ON Activities
FOR EACH ROW
WHEN (NVL(UPPER(OLD.Activity_Status), '-') <> NVL(UPPER(NEW.Activity_Status), '-'))
BEGIN
    INSERT INTO Approval_Logs (Approval_Logs_ID, Supervisor_ID, Approval_Logs_Record_Type, Approval_Logs_Record_ID,
                               Approval_Logs_Decision, Approval_Logs_Remarks, Approval_Logs_Reviewed_AT)
    VALUES (seq_approval_log_id.NEXTVAL, NULL, 'ACTIVITY', :NEW.Activity_ID, UPPER(:NEW.Activity_Status),
            'Status changed from ' || NVL(:OLD.Activity_Status, '(NULL)') || ' to ' || NVL(:NEW.Activity_Status, '(NULL)'), SYSDATE);
END;
/

PROMPT === 7. Log certification status ===
CREATE OR REPLACE TRIGGER trg_log_certification_status
AFTER UPDATE OF Certificate_Status ON Certifications
FOR EACH ROW
WHEN (NVL(UPPER(OLD.Certificate_Status), '-') <> NVL(UPPER(NEW.Certificate_Status), '-'))
BEGIN
    INSERT INTO Approval_Logs (Approval_Logs_ID, Supervisor_ID, Approval_Logs_Record_Type, Approval_Logs_Record_ID,
                               Approval_Logs_Decision, Approval_Logs_Remarks, Approval_Logs_Reviewed_AT)
    VALUES (seq_approval_log_id.NEXTVAL, NULL, 'CERTIFICATION', :NEW.Certificate_ID, UPPER(:NEW.Certificate_Status),
            'Status changed from ' || NVL(:OLD.Certificate_Status, '(NULL)') || ' to ' || NVL(:NEW.Certificate_Status, '(NULL)'), SYSDATE);
END;
/

PROMPT === 8. Log internship status ===
CREATE OR REPLACE TRIGGER trg_log_internship_status
AFTER UPDATE OF Internship_Status ON Internships
FOR EACH ROW
WHEN (NVL(UPPER(OLD.Internship_Status), '-') <> NVL(UPPER(NEW.Internship_Status), '-'))
BEGIN
    INSERT INTO Approval_Logs (Approval_Logs_ID, Supervisor_ID, Approval_Logs_Record_Type, Approval_Logs_Record_ID,
                               Approval_Logs_Decision, Approval_Logs_Remarks, Approval_Logs_Reviewed_AT)
    VALUES (seq_approval_log_id.NEXTVAL, NULL, 'INTERNSHIP', :NEW.Internship_ID, UPPER(:NEW.Internship_Status),
            'Status changed from ' || NVL(:OLD.Internship_Status, '(NULL)') || ' to ' || NVL(:NEW.Internship_Status, '(NULL)'), SYSDATE);
END;
/

PROMPT === 9. Log project status ===
CREATE OR REPLACE TRIGGER trg_log_project_status
AFTER UPDATE OF Project_Status ON Projects
FOR EACH ROW
WHEN (NVL(UPPER(OLD.Project_Status), '-') <> NVL(UPPER(NEW.Project_Status), '-'))
BEGIN
    INSERT INTO Approval_Logs (Approval_Logs_ID, Supervisor_ID, Approval_Logs_Record_Type, Approval_Logs_Record_ID,
                               Approval_Logs_Decision, Approval_Logs_Remarks, Approval_Logs_Reviewed_AT)
    VALUES (seq_approval_log_id.NEXTVAL, NULL, 'PROJECT', :NEW.Project_ID, UPPER(:NEW.Project_Status),
            'Status changed from ' || NVL(:OLD.Project_Status, '(NULL)') || ' to ' || NVL(:NEW.Project_Status, '(NULL)'), SYSDATE);
END;
/

PROMPT === 10. Prevent approving an incomplete activity ===
CREATE OR REPLACE TRIGGER TRG_NO_INCOMPLETE_APPROVAL
BEFORE INSERT OR UPDATE ON Activities
FOR EACH ROW
BEGIN
    IF UPPER(:NEW.Activity_Status) = 'APPROVED' THEN
        IF :NEW.Student_ID IS NULL
           OR :NEW.Activity_Type_ID IS NULL
           OR :NEW.Activity_Title IS NULL
           OR :NEW.Activity_Start_Date IS NULL
           OR :NEW.Activity_End_Date IS NULL
           OR :NEW.Activity_Hours IS NULL
           OR :NEW.Organization_ID IS NULL
           OR :NEW.Activity_Certificate_Ref IS NULL
        THEN
            RAISE_APPLICATION_ERROR(-20002, 'Cannot approve incomplete activity record');
        END IF;
    END IF;
END;
/

PROMPT === 11. Prevent approving an incomplete certification ===
CREATE OR REPLACE TRIGGER TRG_NO_INCOMPLETE_CERT
BEFORE INSERT OR UPDATE ON Certifications
FOR EACH ROW
BEGIN
    IF UPPER(:NEW.Certificate_Status) = 'APPROVED' AND (:NEW.Student_ID IS NULL
       OR :NEW.Organization_ID IS NULL OR :NEW.Certificate_Name IS NULL
       OR :NEW.Certificate_Credential_Code IS NULL OR :NEW.Certificate_Issue_Date IS NULL
       OR :NEW.Certificate_Equivalent_Hours IS NULL) THEN
        RAISE_APPLICATION_ERROR(-20005, 'Cannot approve incomplete certification');
    END IF;
END;
/

PROMPT === 12. Prevent approving an incomplete internship ===
CREATE OR REPLACE TRIGGER TRG_NO_INCOMPLETE_INTERN
BEFORE INSERT OR UPDATE ON Internships
FOR EACH ROW
BEGIN
    IF UPPER(:NEW.Internship_Status) = 'APPROVED' AND (:NEW.Student_ID IS NULL
       OR :NEW.Organization_ID IS NULL OR :NEW.Internship_Role_Title IS NULL
       OR :NEW.Internship_Start_Date IS NULL OR :NEW.Internship_End_Date IS NULL
       OR :NEW.Internship_Hours IS NULL OR :NEW.Internship_Completion_Ref IS NULL) THEN
        RAISE_APPLICATION_ERROR(-20006, 'Cannot approve incomplete internship');
    END IF;
END;
/

PROMPT === Extra certifications (simulated data) ===
INSERT INTO Certifications
SELECT seq_certificate_id.NEXTVAL, Student_ID, 1, 'Introduction to Databases',
       'SIM-' || Student_ID, DATE '2026-05-01', NULL, 10, 'Approved'
FROM Students s
WHERE NOT EXISTS (SELECT 1 FROM Certifications c WHERE c.Student_ID = s.Student_ID);
COMMIT;