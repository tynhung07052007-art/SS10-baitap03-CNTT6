CREATE DATABASE dtb_bt03;
USE dtb_bt03;

CREATE TABLE Departments (
Dept_ID INT PRIMARY KEY,
Dept_Name VARCHAR(10)
);

CREATE TABLE Invoices (
Invoice_ID INT PRIMARY KEY,
Dept_ID INT,
Amount DECIMAL(10, 2)
);

INSERT INTO Departments VALUES
(1, 'Khoa1'),
(2, 'Khoa2');

INSERT INTO Invoices VALUES
(101, 1, 500.00),
(102, 2, 300.00),
(103, 2, 1000.00);

CREATE VIEW Department_Revenue_View AS
SELECT
Departments.Dept_Name,
COUNT(Invoices.Invoice_ID) AS Total_Patients,
SUM(Invoices.Amount) AS Total_Revenue
FROM Departments
JOIN Invoices ON Departments.Dept_ID = Invoices.Dept_ID
GROUP BY Departments.Dept_Name;

SELECT * 
FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Total_Revenue = 9999
WHERE Dept_Name = 'Khoa1';


