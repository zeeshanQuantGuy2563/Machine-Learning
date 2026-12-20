CREATE DATABASE employee;

USE employee;

CREATE TABLE data
(EmpID INT UNIQUE PRIMARY KEY,
FirstName VARCHAR(20),
LastName VARCHAR(20),
Department VARCHAR(20),
Salary INT,
HireDate DATE
);

INSERT INTO data
(EmpID,FirstName,LastName,Department,Salary,HireDate)
VALUES
(101,"Alice","Johnson","IT",6500,'2020-03-15'),
(102,"Mark","Rivera","HR",4800,'2019-07-22'),
(103,"Sophia","Lee","Finance",7200,'2021-01-10'),
(104,"Daniel","Kim","IT",5800,'2018-11-05'),
(105,"Emma","Brown","Marketing",5300,'2022-04-18'),
(106,"Liam","Patel","Finance",6900,'2020-09-29'),
(107,"Olivia","Garcia","HR",4600,'2017-06-30'),
(108,"Noah","Thompson","IT",7500,'2023-02-12'),
(109,"Ava","Martinez","Marketing",5100,'2019-12-02'),
(110,"Ethan","Davis","Finance",8000,'2016-05-14');

-- Q1.
SELECT * FROM data;

-- Q2.
SELECT FirstName,LastName,Salary FROM data;

-- Q3.
SELECT * FROM data
WHERE Department="IT";

-- Q4.
SELECT * FROM data
WHERE Salary>6000;

-- Q5.
SELECT * FROM data
ORDER BY HireDate ASC;

-- Q6.
SELECT DISTINCT Department FROM data;

-- Q7.
SELECT * FROM data
WHERE (FirstName>="A") AND (FirstName<"B");

-- Q8. 
SELECT * FROM data
WHERE Salary BETWEEN 4000 AND 7000;

-- Q9.
SELECT avg(Salary) FROM data;

-- Q10.
SELECT Department,count(EmpID) FROM data
GROUP BY Department
HAVING count(EmpID)>=3;
