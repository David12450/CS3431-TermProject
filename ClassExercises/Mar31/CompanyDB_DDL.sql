DROP TABLE ProjectEmp;
DROP TABLE Proj;
ALTER TABLE Dept DROP CONSTRAINT dept_mgr_fkey;
DROP TABLE Emp;
DROP TABLE Dept;


CREATE TABLE Dept (
    dno INTEGER,
    dname VARCHAR(30),
    mgr CHAR(11),
    PRIMARY KEY(dno)
);

CREATE TABLE Emp (
    ssn CHAR(11),
    ename VARCHAR(30) NOT NULL,
    dno INTEGER NOT NULL,
    sal REAL,
    PRIMARY KEY(ssn),
    FOREIGN KEY (dno) REFERENCES Dept(dno)
);

CREATE TABLE Proj (
    proj_id INTEGER,
    ptitle VARCHAR(50) NOT NULL,
    startdate DATE,
    enddate DATE,
    numemp INTEGER DEFAULT 0,
    PRIMARY KEY(proj_id)
);

CREATE TABLE ProjectEmp (
    proj_id INTEGER,
    ssn CHAR(11),
    begindate DATE,
    PRIMARY KEY (proj_id, ssn),
    FOREIGN KEY(proj_id) REFERENCES Proj(proj_id),
    FOREIGN KEY(ssn) REFERENCES Emp(ssn)
);

INSERT INTO Dept (dno, dname, mgr) VALUES (111, 'HR', '111-00-1111');
INSERT INTO Dept (dno, dname, mgr) VALUES (222, 'Research', '112-00-1111');
INSERT INTO Dept (dno, dname, mgr) VALUES (333, 'Production', '114-00-1111');
INSERT INTO Dept (dno, dname, mgr) VALUES (444, 'Hardware', '117-00-1111');
INSERT INTO Dept (dno, dname, mgr) VALUES (555, 'Accounting and Finance', '118-00-1111');
INSERT INTO Dept (dno, dname, mgr) VALUES (666, 'Testing', '120-00-1111');
INSERT INTO Dept (dno, dname, mgr) VALUES (777, 'Marketing', '126-00-1111');
INSERT INTO Dept (dno, dname, mgr) VALUES (888, 'Purchasing', '128-00-1111');

SELECT COUNT(*) FROM Dept;

INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('111-00-1111', 'Alice', 111, 70000);
INSERT INTO Emp (ssn, ename, dno)  VALUES ('112-00-1111','Lisa', 222);
INSERT INTO Emp (ssn, ename, dno)  VALUES ('113-00-1111','Tom', 333);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('114-00-1111','Mary', 333, 65000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('115-00-1111','Pete', 444, 50000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('116-00-1111','Ali', 444, 55000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('117-00-1111','John', 444, 75000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('118-00-1111','Jared', 555, 65000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('119-00-1111','Jim', 555, 45000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('120-00-1111','Sam', 666, 55000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('121-00-1111','Joe', 666, 47000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('122-00-1111','Matthew', 666, 45000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('123-00-1111','Brendon', 666, 46000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('124-00-1111','Jimmy', 666, 45000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('125-00-1111','Casey', 666, 45000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('126-00-1111','Kelly', 777, 65000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('127-00-1111','Rose', 777, 45000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('128-00-1111','Robin', 888, 60000);
INSERT INTO Emp (ssn, ename, dno)  VALUES ('129-00-1111','Sophia', 888);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('130-00-1111','Sammy', 888, 50000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('131-00-1111','Amy', 888, 50000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('132-00-1111','Jack', 111, 82000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('133-00-1111','Alli', 222, 52000);
INSERT INTO Emp (ssn, ename, dno, sal)  VALUES ('134-00-1111','O''Fallon', 333, 64000);

SELECT COUNT(*) FROM Emp;


INSERT INTO Proj (proj_id, ptitle, startdate, enddate, numemp) VALUES (1, 'Educational Software',to_date('2023/01/20','yyyy/mm/dd'), null, 6);
INSERT INTO Proj (proj_id, ptitle, startdate, enddate, numemp) VALUES (2, 'Tax Software',to_date('2022/12/15','yyyy/mm/dd'), to_date('2024-01-01','yyyy/mm/dd'), 3);
INSERT INTO Proj (proj_id, ptitle, startdate, enddate, numemp) VALUES (3, 'K-12 Education',to_date('2023-02-20','yyyy/mm/dd'), null, 5);

SELECT COUNT(*) FROM Proj;


INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '111-00-1111', to_date('2023/01/20','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '112-00-1111', to_date('2023/01/20','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '113-00-1111', to_date('2023/01/30','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '114-00-1111', to_date('2023/02/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '115-00-1111', to_date('2023/02/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '116-00-1111', to_date('2023/02/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (2, '111-00-1111', to_date('2022/12/30','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (2, '117-00-1111', to_date('2022/12/15','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (2, '118-00-1111', to_date('2022/12/15','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '114-00-1111', to_date('2023/04/20','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '119-00-1111', to_date('2023/04/30','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '120-00-1111', to_date('2023/04/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '121-00-1111', to_date('2023/04/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '117-00-1111', to_date('2023/04/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '122-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '123-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '124-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (1, '125-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (2, '126-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (2, '127-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (2, '129-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '130-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '131-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '132-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '133-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '134-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (2, '134-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '128-00-1111', to_date('2023/01/01','yyyy/mm/dd'));
INSERT INTO ProjectEmp (proj_id, ssn, begindate) VALUES (3, '111-00-1111', to_date('2024/02/18','yyyy/mm/dd'));


ALTER TABLE Dept
 ADD CONSTRAINT dept_mgr_fkey FOREIGN KEY (mgr) REFERENCES Emp(ssn);
