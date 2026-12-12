
CREATE DATABASE HospitalDB;
USE HospitalDB;

-- 1. Patients Table
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(50),
    Phone VARCHAR(15)
);

INSERT INTO Patients VALUES
(1, 'Aarav Sharma', 'Male', 35, 'Mumbai', '9000000001'),
(2, 'Priya Patel', 'Female', 28, 'Thane', '9000000002'),
(3, 'Rohan Desai', 'Male', 52, 'Pune', '9000000003'),
(4, 'Sneha Kulkarni', 'Female', 41, 'Nashik', '9000000004'),
(5, 'Vikram Singh', 'Male', 63, 'Mumbai', '9000000005'),
(6, 'Neha Joshi', 'Female', 32, 'Thane', '9000000006'),
(7, 'Rahul Mehta', 'Male', 24, 'Pune', '9000000007'),
(8, 'Ananya Roy', 'Female', 46, 'Kolkata', '9000000008'),
(9, 'Karan Shah', 'Male', 57, 'Mumbai', '9000000009'),
(10, 'Pooja Nair', 'Female', 38, 'Navi Mumbai', '9000000010');

-- 2. Doctors Table
CREATE TABLE Doctors (
    Doctor_ID INT PRIMARY KEY,
    Doctor_Name VARCHAR(100),
    Specialization VARCHAR(50),
    Salary DECIMAL(10,2),
    Department VARCHAR(50)
);

INSERT INTO Doctors VALUES
(101, 'Dr. Amit Verma', 'Cardiology', 150000, 'Cardiology'),
(102, 'Dr. Meera Shah', 'Neurology', 140000, 'Neurology'),
(103, 'Dr. Raj Malhotra', 'Orthopedics', 130000, 'Orthopedics'),
(104, 'Dr. Kavita Rao', 'Pediatrics', 110000, 'Pediatrics'),
(105, 'Dr. Suresh Iyer', 'Dermatology', 100000, 'Dermatology'),
(106, 'Dr. Nisha Gupta', 'General Medicine', 120000, 'General Medicine');

-- 3. Appointments Table
CREATE TABLE Appointments (
    Appointment_ID INT PRIMARY KEY,
    Patient_ID INT,
    Doctor_ID INT,
    Appointment_Date DATE,
    Reason VARCHAR(100),
    Status VARCHAR(20),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

INSERT INTO Appointments VALUES
(1001, 1, 101, '2026-01-05', 'Chest pain', 'Completed'),
(1002, 2, 106, '2026-01-06', 'Fever', 'Completed'),
(1003, 3, 102, '2026-01-08', 'Headache', 'Completed'),
(1004, 4, 103, '2026-01-10', 'Knee pain', 'Completed'),
(1005, 5, 101, '2026-01-12', 'Heart checkup', 'Completed'),
(1006, 6, 104, '2026-01-15', 'Child consultation', 'Cancelled'),
(1007, 7, 105, '2026-01-18', 'Skin allergy', 'Completed'),
(1008, 8, 106, '2026-01-20', 'Blood pressure', 'Scheduled'),
(1009, 9, 102, '2026-01-22', 'Migraine', 'Completed'),
(1010, 10, 103, '2026-01-25', 'Back pain', 'Scheduled'),
(1011, 1, 106, '2026-02-02', 'Follow-up', 'Completed'),
(1012, 2, 105, '2026-02-04', 'Skin consultation', 'Scheduled');

-- 4. Admissions Table
CREATE TABLE Admissions (
    Admission_ID INT PRIMARY KEY,
    Patient_ID INT,
    Room_No VARCHAR(10),
    Admit_Date DATE,
    Discharge_Date DATE,
    Diagnosis VARCHAR(100),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

INSERT INTO Admissions VALUES
(501, 1, 'A101', '2026-01-04', '2026-01-08', 'Heart condition'),
(502, 3, 'B202', '2026-01-07', '2026-01-12', 'Neurological disorder'),
(503, 4, 'C105', '2026-01-09', '2026-01-11', 'Knee injury'),
(504, 5, 'A102', '2026-01-11', '2026-01-18', 'Cardiac monitoring'),
(505, 6, 'P101', '2026-01-14', '2026-01-16', 'Infection'),
(506, 8, 'B205', '2026-01-19', '2026-01-23', 'Hypertension'),
(507, 9, 'B201', '2026-01-21', '2026-01-26', 'Migraine'),
(508, 10, 'C110', '2026-01-24', NULL, 'Back injury');

-- 5. Billing Table
CREATE TABLE Billing (
    Bill_ID INT PRIMARY KEY,
    Patient_ID INT,
    Admission_ID INT,
    Bill_Date DATE,
    Total_Amount DECIMAL(10,2),
    Payment_Status VARCHAR(20),
    Payment_Method VARCHAR(30),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Admission_ID) REFERENCES Admissions(Admission_ID)
);

INSERT INTO Billing VALUES
(9001, 1, 501, '2026-01-08', 45000, 'Paid', 'UPI'),
(9002, 3, 502, '2026-01-12', 65000, 'Paid', 'Card'),
(9003, 4, 503, '2026-01-11', 22000, 'Paid', 'Cash'),
(9004, 5, 504, '2026-01-18', 85000, 'Pending', 'Insurance'),
(9005, 6, 505, '2026-01-16', 18000, 'Paid', 'UPI'),
(9006, 8, 506, '2026-01-23', 32000, 'Pending', 'Insurance'),
(9007, 9, 507, '2026-01-26', 27000, 'Paid', 'Card'),
(9008, 10, 508, '2026-02-01', 40000, 'Pending', 'Insurance');

desc admissions;
SELECT * FROM admissions;
SELECT * FROM appointments;
SELECT * FROM billing;
SELECT * FROM doctors;
SELECT * FROM patients;
-- USING WHERE CLAUSE
SELECT 
    *
FROM
    patients
WHERE
    city = 'Mumbai';
SELECT 
    *
FROM
    patients
WHERE
    city IN ('Mumbai' , 'Thane');
SELECT 
    *
FROM
    patients
WHERE
    city = 'Mumbai' AND gender = 'Male';
SELECT 
    *
FROM
    appointments
WHERE
    Appointment_Date BETWEEN '2026-01-12' AND '2026-02-02';

select * from admissions where Discharge_Date is null;
select * from billing Where Payment_Status = 'Pending' and Total_Amount > 30000;
-- Aggregation Functions
SELECT count(*) as Total_Patients from patients;
SELECT 
    COUNT(*) AS Total_appoointments
FROM
    appointments
WHERE
    Status = 'Completed';
SELECT Status as Status_name , count(*) as Total_appointments from appointments
group by status;
select * from doctors;
select Doctor_Name, Specialization, Salary
from doctors
order by Salary desc
limit 1;

select avg(Salary) as Avg_salary from doctors;
select * from billing;
select Payment_Method , sum(Total_Amount) as Total_Billing
from billing
Group by Payment_Method;

-- Joins
-- Show patient names with their doctor names
select * from patients;
select p.Patient_Name,
       d.Doctor_name,
       a.Appointment_Date,
       a.Status
from patients p
JOIN appointments a
ON p.Patient_ID = a.Patient_ID
JOIN doctors d
ON a.Doctor_ID = d.Doctor_ID;

SELECT p.Patient_Name,
       b.Total_Amount,
       b.Payment_Status,
       b.Payment_Method
from patients p
JOIN billing b 
ON p.Patient_ID = b.Patient_ID
WHERE Payment_Status = 'Pending';
 
 -- Find doctors who have more than one appointment
SELECT d.Doctor_Name,
         count(a.Appointment_ID) AS Total_Appointments
from doctors d
JOIN appointments a
ON d.Doctor_ID = a.Doctor_ID
GROUP BY d.Doctor_ID, d.Doctor_Name
HAVING Total_Appointments > 1;

-- Find patients who have never been admitted
SELECT p.Patient_ID,
       p.Patient_Name
from Patients p
LEFT JOIN admissions a
ON p.Patient_ID = a.Patient_ID
WHERE a.Admission_ID IS NULL;

-- SUBQUERY
-- Find patients whose bills are above the average bill
SELECT p.Patient_Name,
       b.Total_Amount
FROM patients p
JOIN billing b
ON p.Patient_ID = b.Patient_ID
WHERE b.Total_Amount > (
SELECT AVG(Total_Amount)
FROM billing
);

-- WINDOW function
SELECT d.Doctor_Name,
       COUNT(a.Appointment_ID) as Total_Appointment,
       RANK() OVER( ORDER BY COUNT(a.Appointment_ID) desc) as Doctor_Rank
       from doctors d
       LEFT JOIN appointments a
       ON d.Doctor_ID = a.Doctor_ID
GROUP BY d.Doctor_ID, d.Doctor_Name;
SELECT * 
FROM(
    SELECT
        Doctor_Name,
        Department,
        Salary,
        dense_rank () over (
            PARTITION BY Department
            ORDER BY Salary DESC
        ) AS Salary_Rank
    FROM Doctors
    ) as ranked_doctors
    where Salary_Rank = 1;
    -- DATE FUNCTION
    -- Find patients admitted for more than 3 days
   SELECT
    p.Patient_Name,
    a.Admit_Date,
    a.Discharge_Date,
    DATEDIFF(
        COALESCE(a.Discharge_Date, CURDATE()),
        a.Admit_Date
    ) AS Stay_Days
FROM Patients p
JOIN Admissions a
    ON p.Patient_ID = a.Patient_ID
WHERE Discharge_Date IS NOT NULL AND DATEDIFF(
    COALESCE(a.Discharge_Date, CURDATE()),
    a.Admit_Date 
) > 3;
-- Find monthly appointment counts
SELECT
    DATE_FORMAT(Appointment_Date, '%Y-%m') AS Appointment_Month,
    COUNT(*) AS Total_Appointments
FROM Appointments
GROUP BY DATE_FORMAT(Appointment_Date, '%Y-%m')
ORDER BY Appointment_Month;
 
 desc appointments;
 desc billing;
 desc doctors;

 desc patients;


SELECT
    Patient_ID,
    Appointment_ID,
    Appointment_Date,
    ROW_NUMBER() OVER (
        PARTITION BY Patient_ID
        ORDER BY Appointment_Date
    ) AS Appointment_Number
FROM Appointments;
SELECT
	d.Doctor_Name,
    d.Specialization,
    COUNT(a.Appointment_ID) AS Total_Appointments
FROM Doctors d
JOIN Appointments a
    ON d.Doctor_ID = a.Doctor_ID
GROUP BY d.Doctor_Name,d.Specialization
ORDER BY Total_Appointments DESC
LIMIT 1;