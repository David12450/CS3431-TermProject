DROP TABLE TAG;
DROP TABLE AcademicField;
DROP TABLE Watched;
DROP TABLE MeetingRecording;
DROP TABLE Mention;
DROP TABLE Message;
DROP TABLE Attendance; 
DROP TABLE Meeting;
DROP TABLE Enrollment;
DROP TABLE Teaching;
DROP TABLE Course;
DROP TABLE Instructor;
DROP TABLE Student;
DROP TABLE vClassUser;

CREATE TABLE vClassUser(
	userID INTEGER,
	firstname VARCHAR(20),
	lastname VARCHAR(20),
	pronouns VARCHAR(20),
	email VARCHAR(25) UNIQUE, 
	passwordHash VARCHAR(128),
	PRIMARY KEY (userID)
);

CREATE TABLE Student (
	userID INTEGER,
	PRIMARY KEY (userID),
	FOREIGN KEY (userID) REFERENCES vClassUser(userID)
);

CREATE TABLE Instructor (
	userID INTEGER,
	title VARCHAR(40),
	PRIMARY KEY (userID),
	FOREIGN KEY (userID) REFERENCES vClassUser(userID)
);

CREATE TABLE AcademicField (
	instructorID INTEGER,
	field VARCHAR(25),
	PRIMARY KEY (InstructorID, field),
	FOREIGN KEY (InstructorID) REFERENCES Instructor(userID)
); 

CREATE TABLE Course(
	courseID INTEGER,
	title VARCHAR(20),
	description VARCHAR(100),
	instructorID INTEGER NOT NULL,
	PRIMARY KEY (courseID),
	FOREIGN KEY (instructorID) REFERENCES Instructor(userID)
);

CREATE TABLE Teaching(
	instructorID INTEGER,
	courseID INTEGER,
	PRIMARY KEY (instructorID, courseID),
	FOREIGN KEY (instructorID) REFERENCES Instructor(userID),
	FOREIGN KEY (courseID) REFERENCES Course(courseID)
);

CREATE TABLE Enrollment(
	studentID INTEGER,
	courseID INTEGER,
	enrollmentDate DATE,
	PRIMARY KEY (studentID, courseID),
	FOREIGN KEY (studentID) REFERENCES Student(UserID),
	FOREIGN KEY (courseID) REFERENCES Course(courseID)
);

CREATE TABLE Meeting(
	meetingID INTEGER,
	hostID INTEGER NOT NULL,
	courseID INTEGER,
	title VARCHAR(30),
	startTime TIMESTAMP,
	duration INTEGER,
	passcode VARCHAR(20),
	PRIMARY KEY (meetingID),
	FOREIGN KEY (hostID) REFERENCES Instructor(userID),
	FOREIGN KEY (courseID) REFERENCES Course(courseID)
);

CREATE TABLE Attendance (
	studentID INTEGER,
	meetingID INTEGER,
	fromTime TIMESTAMP(3),
	toTime TIMESTAMP(3),
	PRIMARY KEY (studentID, meetingID),
	FOREIGN KEY (StudentID) REFERENCES Student(userID),
	FOREIGN KEY (meetingID) REFERENCES Meeting(meetingID)
);

CREATE TABLE Message(
	message_id INTEGER,
	meetingID INTEGER,
	userID INTEGER NOT NULL,
	time TIMESTAMP,
	text VARCHAR(100),
	PRIMARY KEY (message_id, meetingID),
	FOREIGN KEY (meetingID) REFERENCES Meeting(meetingID),
	FOREIGN KEY (userID) REFERENCES vClassUser(userID)
);

CREATE TABLE Mention(
	message_id INTEGER,
	meetingID INTEGER,
	userID INTEGER,
	PRIMARY KEY (message_id, meetingID, userID),
	FOREIGN KEY (message_id, meetingID) REFERENCES Message(message_id, meetingID),
	FOREIGN KEY (userID) REFERENCES vClassUser(userID)
);

CREATE TABLE MeetingRecording(
	number INTEGER,
	meetingID INTEGER,
	startTime TIMESTAMP(3),
	endTime TIMESTAMP(3),
	PRIMARY KEY (number, meetingID),
	FOREIGN KEY (meetingID) REFERENCES Meeting(meetingID)
);

CREATE TABLE Watched(
	studentID INTEGER,
	recordingNumber INTEGER,
	meetingID INTEGER,
	PRIMARY KEY (studentID, meetingID, recordingNumber),
	FOREIGN KEY (studentID) REFERENCES Student(userID),
	FOREIGN KEY (recordingNumber, meetingID) REFERENCES MeetingRecording(number, meetingID) 
);


CREATE TABLE Tag(
	number INTEGER,
	meetingID INTEGER,
	tag VARCHAR(20),
	PRIMARY KEY (number, meetingID, tag),
	FOREIGN KEY (number, meetingID) REFERENCES MeetingRecording(number, meetingID)
);