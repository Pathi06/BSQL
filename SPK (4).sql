CREATE DATABASE db_PrathamTraining
use db_PrathamTraining


DROP DATABASE db_PrathamTraining

CREATE TABLE Student
(ID INT,
NAME Varchar(25))


CREATE SCHEMA Registration

CREATE SCHEMA Registratio

SELECT * FROM sys.schemas

CREATE TABLE Registration.Student
(ID INT,
NAME Varchar(25))

CREATE TABLE Registration.Faculty
(ID INT,
NAME Varchar(25),
Email Varchar(25))

DROP TABLE Registration.Faculty



CREATE TABLE Registration.Employee
(
Emp_Id INT PRIMARY KEY IDENTITY (5001,1),
Name VARCHAR(50) NOT NULL,
Contact BIGINT NOT NULL,
Email VARCHAR(30) UNIQUE NOT NULL,
STATUS VARCHAR(10) DEFAULT 'InActive',
Salary DEC(10,2) CHECK (Salary > 0)
)

INSERT INTO Registration.Employee(Name,Contact,Email,STATUS,Salary)
VALUES('Pratham',1236547890,'pratham@gmail.com','Active',25000)

select * from Registration.Employee

INSERT INTO Registration.Employee(Name,Contact,Email,STATUS,Salary)
VALUES('Khusi',9878456512,'Khusi@gmail.com','Active',45000),
('shrey',6545123215,'shrey@gmail.com','Active',35000)


INSERT INTO Registration.Employee(Name,Contact,Email,STATUS,Salary)
VALUES('Pujan',7845653215,' ','InActive',15000)

INSERT INTO Registration.Employee(Name,Contact,Email,Salary)
VALUES('Hiren',7898789878,'Hiren@gmail.com',1000)

INSERT INTO Registration.Employee(Name,Contact,Email,Salary)
VALUES('Manav',3265987845,'Manav@gmail.com',-100)

select * from Registration.Employee



CREATE TABLE Registration.Student
(
EnNo INT PRIMARY KEY IDENTITY (1001,1),
Name VARCHAR(50) NOT NULL,
Contact BIGINT NOT NULL,
Email VARCHAR(30) UNIQUE NOT NULL,
Dept_ID INT
FOREIGN KEY(Dept_ID) REFERENCES Department(Dept_ID)
)


CREATE TABLE Registration.Student
(
    ID INT PRIMARY KEY IDENTITY(1001, 1),
    EnNo AS 'EC' + CAST(ID AS VARCHAR),
    Name VARCHAR(50) NOT NULL,
    Contact BIGINT NOT NULL,
    Email VARCHAR(30) UNIQUE NOT NULL,
    Dept_ID INT
        FOREIGN KEY(Dept_ID) REFERENCES Department(Dept_ID)
);


DROP TABLE Registration.Student

INSERT INTO Registration.Student(Name,Contact,Email,Dept_ID) VALUES
('Pratham',1236547890,'pratham@gmail.com',902),('Khusi',9878456512,'Khusi@gmail.com',905),
('shrey',6545123215,'shrey@gmail.com',901)


INSERT INTO Registration.Student(Name,Contact,Email,Dept_ID) VALUES
('manav',1236547890,'manav@gmail.com',123)

SELECT * FROM Registration.Student


CREATE TABLE Department
( Dept_ID INT PRIMARY KEY IDENTITY(901,1),
Dept_Name VARCHAR(50)
)
GO
INSERT INTO Department(Dept_Name) VALUES
('Information Technology'),
('Information Communication Technology'),
('Computer Engineering'),
('Electronics Engineering'),
('Civil Engineering'),
('Electrical Engineering'),
('Automobile Enginnering')
select * from Department

DROP TABLE Department


CREATE TABLE Faculty
( F_Id INT PRIMARY KEY IDENTITY(4001,1),
Name VARCHAR(50) NOT NULL
)


INSERT INTO Faculty(Name)
VALUES
('Shrey'),('Pratham'),('Khushi'),('Manav'),('Pujan')

select * from Faculty



select * from sys.tables

select * from Registration.Employee

ALTER TABLE Registration.Employee ADD Country VARCHAR(20)

ALTER TABLE Registration.Employee ALTER COLUMN Country VARCHAR(100)

EXEC sp_rename 'Registration.Employee.STATUS','Status','COLUMN';

ALTER TABLE Registration.Employee DROP COLUMN Country


create table Demo
(ID INT,
Name VARCHAR(10))
GO
INSERT INTO Demo(ID,Name) VALUES(1,'A'),(2,'B'),(3,'C')

SELECT * FROM Demo

alter table Demo alter column ID INT NOT NULL
ALTER TABLE Demo ADD CONSTRAINT pk PRIMARY KEY(ID)

ALTER TABLE Demo DROP CONSTRAINT pk





create table TT1(
ID INT,
NAME VARCHAR(25));
GO
create table TT2(
ID INT,
NAME VARCHAR(25));
GO
create table TT3(
ID INT,
NAME VARCHAR(25));
GO
INSERT INTO TT1(ID,NAME) VALUES (1,'A'),(2,'AA'),(3,'AAA'),(4,'AAAA'),(5,'AAAA');
INSERT INTO TT2(ID,NAME) VALUES (1,'B'),(2,'BB'),(3,'BBB'),(4,'BBBB'),(5,'BBBB');
INSERT INTO TT3(ID,NAME) VALUES (1,'C'),(2,'CC'),(3,'CCC'),(4,'CCCC'),(5,'CCCC');
GO
SELECT * FROM TT1;
SELECT * FROM TT2;
SELECT * FROM TT3;


drop table TT1
truncate table	TT2


DELETE FROM TT3 WHERE NAME='CC';



--UPDATE
UPDATE TT3 SET NAME='khushi' WHERE ID=3;
UPDATE TT3 SET ID=100 WHERE NAME='CCCC';

UPDATE TT3 SET ID=1 WHERE NAME!='HARSH';


UPDATE TT3 SET ID=1002,NAME='VIRAL' WHERE NAME='CCCC';
UPDATE TT3 SET ID=1003,NAME='DIV' WHERE NAME='CCCC';


SELECT * FROM Registration.Employee

--SQL Server SELECT INTO
--SQL Server SELECT INTO statement to copy a table.
/*

SELECT 
    select_list
INTO 
    destination
FROM 
    source
[WHERE condition]

*/
SELECT id,Name,Contact
INTO Registration.MarketingEmployee
FROM Registration.Employee


SELECT * from Registration.MarketingEmployee

SELECT *
INTO CustomerNY
FROM sales.customers
where state='NY'


SELECT *
INTO db_Rachit.dbo.CustomerNY
FROM sales.customers


DROP TABLE CustomerNY
use db_Rachit
select * from CustomerNY

USE db_PrathamTraining
select * from sales.customers

--INSERT INTO


CREATE TABLE DemoStaffs
(id int,
name varchar(50),
phone varchar(15))

select * from DemoStaffs

INSERT INTO DemoStaffs(id,name,phone)
SELECT staff_id,first_name,phone


INSERT INTO DemoStaffs(id,name,phone)
SELECT staff_id,first_name,phone

use db_PrathamTraining

CREATE TABLE DemoCustomer
(id int,
name varchar(50),
phone varchar(15)
)

SELECT *
FROM sales.customeRS


INSERT INTO DemoCustomer(id,name,phone)
SELECT customer_id,first_name,phone
from sales.customeRS
select * from DemoCustomer
