-- Q1.a
SELECT meeting_id, title, passcode, to_char(meeting_time, 'YYYY/MM/DD HH24:MI'), duration, course_id, instructor_id
FROM Meeting eachMeeting
WHERE eachMeeting.duration >
      (SELECT AVG(duration)
       FROM Meeting
       WHERE duration IS NOT NULL)
ORDER BY eachMeeting.meeting_id;

-- Q1.b


SELECT meeting_id, title, passcode, to_char(meeting_time, 'YYYY/MM/DD HH24:MI'), duration, course_id, instructor_id
FROM Meeting eachMeeting
WHERE eachMeeting.duration >
      (SELECT AVG(courseMeeting.duration)
       FROM Meeting courseMeeting
       WHERE courseMeeting.course_id = eachMeeting.course_id
       GROUP BY courseMeeting.course_id)
ORDER BY eachMeeting.meeting_id;

-- Q2

    -- find students in class CS451 who didn't attend a meeting of the course but whatched the meeting recording
SELECT DISTINCT s.student_id, m.meeting_id, m.title, w.recording_number
FROM Student s JOIN EnrolledIn e ON s.student_id = e.student_id
               JOIN Meeting m ON e.course_id = m.course_id
               JOIN Watched w ON w.student_id = s.student_id AND w.meeting_id = m.meeting_id
WHERE e.course_id = 'CS451'
AND m.course_id = 'CS451'
AND NOT EXISTS (
    SELECT *
    FROM Attended a
    WHERE a.student_id = s.student_id
      AND a.meeting_id = m.meeting_id)
ORDER BY s.student_id;


-- Q3

    -- find most recent message poster user
SELECT Users.user_id, firstname, lastname, message_text, meeting_id
FROM Users JOIN Message on Users.user_id = Message.user_id
WHERE message_time >= (
    SELECT Max(message_time)
    FROM Message);


-- Q4

    -- all student who didn't attend any meeting of a course
SELECT DISTINCT e.student_id, e.course_id
FROM EnrolledIn e
WHERE e.course_id IN (SELECT DISTINCT course_id
                      FROM Meeting
                      WHERE course_id IS NOT NULL)
AND (e.student_id, e.course_id) NOT IN (
    SELECT DISTINCT a.student_id, m.course_id
    FROM Attended a JOIN Meeting m ON a.meeting_id = m.meeting_id
    WHERE m.course_id IS NOT NULL)
ORDER BY e.student_id;



-- Q5

    -- instructors that appears in all academicFields
SELECT firstname, lastname, email, title
FROM Instructor i JOIN Users u ON i.instructor_id = u.user_id
                  JOIN AcademicFields af ON i.instructor_id = af.instructor_id
GROUP BY i.instructor_id, u.firstname, u.lastname, u.email, i.title
HAVING COUNT(DISTINCT af.academicfield) = (
        SELECT COUNT(DISTINCT academicfield)
        FROM AcademicFields);


-- Q6

    -- a meeting with a course has to have a passcode
-- a.
CREATE OR REPLACE FUNCTION enforce_passcode_required() RETURNS TRIGGER AS '
    BEGIN
        IF NEW.course_id IS NOT NULL AND NEW.passcode IS NULL THEN
            RAISE EXCEPTION ''Constraint violation: Meeting associated with course % must have a passcode. Passcode cannot be NULL.'', NEW.course_id;
        END IF;
        RETURN NEW;
    END;
' LANGUAGE plpgsql;

CREATE TRIGGER passcodeRequired
    BEFORE INSERT OR UPDATE ON Meeting
    FOR EACH ROW
EXECUTE FUNCTION enforce_passcode_required();

-- b.
    -- insert that raise an error hence not inserting
INSERT INTO Meeting (meeting_id, title, passcode, meeting_time, duration, course_id, instructor_id) VALUES (100, 'Lecture 1', NULL, to_timestamp('2026/01/05 01:10', 'YYYY/MM/DD HH:MI PM'), 51, 'CS321', 1);
    -- insert that doesn't raise an error hence inserting
INSERT INTO Meeting (meeting_id, title, passcode, meeting_time, duration, course_id, instructor_id) VALUES (100, 'Lecture 1', 1403, to_timestamp('2026/01/05 01:10', 'YYYY/MM/DD HH:MI PM'), 51, 'CS321', 1);
    -- update that raise an error hence not updating
UPDATE Meeting SET passcode = NULL WHERE meeting_id = 1;
--UPDATE Meeting SET passcode = '1111' WHERE meeting_id = 1;


-- Q7

    -- assign instructor academic field, set default associated with the course instructor teaches if don't have a field
-- a.
CREATE OR REPLACE FUNCTION enforce_set_academic_field() RETURNS TRIGGER AS '
    DECLARE
        course_title VARCHAR;
        field_exists BOOLEAN;
    BEGIN
        SELECT EXISTS (
            SELECT *
            FROM AcademicFields
            WHERE instructor_id = NEW.instructor_id
        ) INTO field_exists;

        -- If instructor doesn''t have any academic fields
        IF NOT field_exists THEN
            -- Get the title of the new course
            SELECT title INTO course_title
            FROM Course
            WHERE course_id = NEW.course_id;

            -- Add the course title as the instructor''s default academic field
            INSERT INTO AcademicFields (instructor_id, academicfield)
            VALUES (NEW.instructor_id, course_title);

            RAISE NOTICE ''Instructor % had no academic fields. Added "%" as their default academic field.'',
                NEW.instructor_id, course_title;
        END IF;

        RETURN NEW;
    END;
' LANGUAGE plpgsql;

CREATE TRIGGER setAcademicField
    BEFORE INSERT ON Teaches
    FOR EACH ROW
EXECUTE FUNCTION enforce_set_academic_field();

-- b.
    -- insert that will cascade an insert to the AcademicFields table for the instructor
INSERT INTO  Teaches(course_id, instructor_id)  VALUES ('CS437',   1);
    -- insert of instructor that does not result in a cascade insert to the AcademicFields table
INSERT INTO Course (course_id, title, description) VALUES ('CS437--test'  , 'Introduction to Machine Learning'    , 'Undergraduate');
INSERT INTO  Teaches(course_id, instructor_id)  VALUES ('CS437--test',   1);



-- Q8


    -- limit the upper bound of message length
-- a.
CREATE OR REPLACE FUNCTION enforce_message_length()
    RETURNS TRIGGER AS '
    BEGIN
        IF EXISTS (SELECT 1 FROM Student WHERE student_id = NEW.user_id) THEN
            IF LENGTH(NEW.message_text) > 40 THEN
                NEW.message_text := LEFT(NEW.message_text, 40);
                RAISE NOTICE ''Student message truncated to 40 characters. Original length was >40.'';
            END IF;
        ELSIF EXISTS (SELECT 1 FROM Instructor WHERE instructor_id = NEW.user_id) THEN
            IF LENGTH(NEW.message_text) > 40 THEN
                RAISE NOTICE ''Instructor message accepted with length % (exceeds 40 but allowed).'', LENGTH(NEW.message_text);
            END IF;
        ELSE
            RAISE EXCEPTION ''User ID % is neither a student nor an instructor.'', NEW.user_id;
        END IF;
        RETURN NEW;
    END;
' LANGUAGE plpgsql;

CREATE TRIGGER messageLength
    BEFORE INSERT ON Message
    FOR EACH ROW
EXECUTE FUNCTION enforce_message_length();

-- b.

    -- insert for student
INSERT INTO  Message (message_id, meeting_id, message_time, message_text, user_id) VALUES (100  , 1, to_timestamp('2026-01-13 01:13','YYYY/MM/DD HH:MI PM'), 'long message for test 123456789012345678901234567890', 5);
    -- insert for instructor
INSERT INTO  Message (message_id, meeting_id, message_time, message_text, user_id) VALUES (100  , 1, to_timestamp('2026-01-13 01:13','YYYY/MM/DD HH:MI PM'), 'long message for test 123456789012345678901234567890', 1);