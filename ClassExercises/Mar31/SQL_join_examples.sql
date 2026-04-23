DROP TABLE Reserves;
DROP TABLE Boats;
DROP TABLE Sailors;

CREATE TABLE Sailors (
   sid INTEGER, 
   sname VARCHAR(20),
   rating INTEGER, 
   age INTEGER,
   PRIMARY KEY(sid)
);

CREATE TABLE Boats (
   bid INTEGER, 
   bname VARCHAR(20), 
   color VARCHAR(20),
   PRIMARY KEY(bid) 
);

 CREATE TABLE Reserves (
   sid INTEGER, 
   bid INTEGER, 
   day DATE, 
   PRIMARY KEY (sid, bid, day), 
   FOREIGN KEY (sid) REFERENCES Sailors(sid), 
   FOREIGN KEY (bid) REFERENCES Boats(bid)
);

INSERT INTO Sailors VALUES(22,'Dustin',7,45);
INSERT INTO Sailors VALUES(31,'Lubber',8,55);
INSERT INTO Sailors VALUES(95,'Bob',3,60);

INSERT INTO Boats VALUES(101,'Interlake1','Blue');
INSERT INTO Boats VALUES(102,'Interlake2','Red');
INSERT INTO Boats VALUES(103,'Clipper','Green');
INSERT INTO Boats VALUES(104,'Marine','Red');

INSERT INTO Reserves VALUES(22,101,to_date('10/10/2012','MM/DD/YYYY'));
INSERT INTO Reserves VALUES(95,103,to_date('11/12/2012','MM/DD/YYYY'));

-------------------------------------------------------

-- Theta joins
SELECT *
FROM Sailors  
JOIN Reserves ON Sailors.sid = Reserves.sid;

SELECT *
FROM Sailors, Reserves
WHERE Sailors.sid = Reserves.sid;

-- Natural join
SELECT *
FROM Sailors  
NATURAL JOIN Reserves;

-- Outer Joins
SELECT *
FROM Sailors 
FULL OUTER JOIN Reserves ON Sailors.sid = Reserves.sid;

SELECT *
FROM Sailors 
LEFT OUTER JOIN Reserves ON Sailors.sid = Reserves.sid;

SELECT *
FROM Reserves  
RIGHT OUTER JOIN Boats ON Reserves.bid = Boats.bid;

-- What will the following return?

SELECT * FROM Sailors 
FULL OUTER JOIN Boats ON Sailors.sname = Boats.bname;

-- The following two queries compute the same thing
SELECT Sailors.sid, sname
FROM Sailors 
LEFT OUTER JOIN Reserves ON Sailors.sid = Reserves.sid
WHERE bid is  null;

SELECT sid,sname 
FROM Sailors
WHERE sid NOT IN
    (SELECT sid FROM Reserves);


-- The following queries compute the same thing
SELECT * FROM Sailors  
RIGHT OUTER JOIN Reserves ON Sailors.sid = Reserves.sid 
LEFT OUTER JOIN Boats ON Reserves.bid = Boats.bid;
       
SELECT * 
FROM Sailors  
JOIN Reserves ON Sailors.sid = Reserves.sid 
JOIN Boats ON Reserves.bid = Boats.bid;

--Employees who doesnt work on any projects (alternative)
SELECT * 
FROM Emp
WHERE ssn NOT IN (SELECT ssn FROM projectEmp);

SELECT * 
FROM Emp LEFT OUTER JOIN projectEmp ON Emp.ssn=projectEmp.ssn
WHERE projectEmp.proj_id IS NULL;