DROP TABLE IF EXISTS Watched;
DROP TABLE IF EXISTS Message;
DROP TABLE IF EXISTS  MeetingRecording;
DROP TABLE IF EXISTS  Attended;
DROP TABLE IF EXISTS Meeting;
DROP TABLE IF EXISTS Teaches;
DROP TABLE IF EXISTS EnrolledIn;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS AcademicFields;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Instructor;
DROP TABLE IF EXISTS Users;


CREATE TABLE Users(
    user_id INTEGER,
    email VARCHAR UNIQUE NOT NULL,
    firstname VARCHAR,
    lastname VARCHAR,
    PRIMARY KEY (user_id)
);

CREATE TABLE Instructor(
    instructor_id INTEGER,
    title VARCHAR,
    PRIMARY KEY (instructor_id),
    FOREIGN KEY (instructor_id) REFERENCES Users(user_id)
);

CREATE TABLE Student(
    student_id INTEGER,
    PRIMARY KEY (student_id),
    FOREIGN KEY (student_id) REFERENCES Users(user_id)
);


CREATE TABLE AcademicFields(
    instructor_id INTEGER,
    academicfield VARCHAR NOT NULL,
    PRIMARY KEY (instructor_id,academicfield),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Course(
    course_id VARCHAR,
    title VARCHAR NOT NULL,
    description VARCHAR,
    PRIMARY KEY (course_id)
);

CREATE TABLE EnrolledIn(
    course_id VARCHAR,
    student_id INTEGER,
    enrollment_date TIMESTAMP,
    PRIMARY KEY (course_id,student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

CREATE TABLE Teaches(
    course_id VARCHAR,
    instructor_id INTEGER,
    PRIMARY KEY (course_id,instructor_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Meeting(
    meeting_id INTEGER,
    title VARCHAR NOT NULL,
    passcode VARCHAR,
    meeting_time TIMESTAMP,
    duration INTEGER,
    course_id VARCHAR,
    instructor_id INTEGER NOT NULL,
    PRIMARY KEY (meeting_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Attended(
    student_id INTEGER,
    meeting_id INTEGER,
    from_timestamp TIMESTAMP,
    to_timestamp TIMESTAMP,
    PRIMARY KEY (student_id,meeting_id),
    FOREIGN KEY (meeting_id) REFERENCES Meeting(meeting_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

CREATE TABLE MeetingRecording(
    recording_number INTEGER,
    meeting_id INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    PRIMARY KEY (recording_number,meeting_id),
    FOREIGN KEY (meeting_id) REFERENCES Meeting(meeting_id)
);

CREATE TABLE Message(
    message_id INTEGER,
    meeting_id INTEGER,
    message_time TIMESTAMP NOT NULL,
    message_text VARCHAR NOT NULL,
    user_id INTEGER NOT NULL,
    PRIMARY KEY (message_id,meeting_id),
    FOREIGN KEY (meeting_id) REFERENCES Meeting(meeting_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Watched(
    recording_number INTEGER,
    meeting_id INTEGER,
    student_id INTEGER,
    PRIMARY KEY (recording_number,meeting_id,student_id),
    FOREIGN KEY (recording_number,meeting_id) REFERENCES MeetingRecording(recording_number,meeting_id),
    FOREIGN KEY (student_id) REFERENCES Student (student_id)
);
