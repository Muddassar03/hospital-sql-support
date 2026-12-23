-- Hospital Database Support Project
-- Fictional hospital training database

-- 1. Create Patients Table

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(40) NOT NULL
);

INSERT INTO Patients VALUES
(101, 'Demo A'),
(102, 'Demo B'),
(103, 'Demo C'),
(104, 'Demo D'),
(105, 'Demo E');


-- 2. Create Doctors Table

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(40) NOT NULL,
    Department VARCHAR(40) NOT NULL
);

INSERT INTO Doctors VALUES
(1, 'Clinician A', 'Cardiology'),
(2, 'Clinician B', 'Dental'),
(3, 'Clinician C', 'Dermatology');


-- 3. Create Appointments Table

CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT NOT NULL REFERENCES Patients(PatientID),
    DoctorID INT NOT NULL REFERENCES Doctors(DoctorID),
    VisitDay DATE NOT NULL,
    VisitTime CHAR(5) NOT NULL,
    BookingStatus VARCHAR(15) NOT NULL
);

INSERT INTO Appointments VALUES
(1001,101,1,'2026-12-20','09:00','Completed'),
(1002,102,2,'2026-12-20','10:00','Cancelled'),
(1003,103,3,'2026-12-20','11:00','Completed'),
(1004,104,1,'2026-12-21','12:00','Booked'),
(1005,105,2,'2026-12-21','13:00','Booked'),
(1006,105,2,'2026-12-21','13:00','Booked');


-- 4. Create Billing Table

CREATE TABLE Billing (
    BillID INT PRIMARY KEY,
    AppointmentID INT NOT NULL
        REFERENCES Appointments(AppointmentID),
    AmountSAR DECIMAL(10,2) NOT NULL,
    PaymentStatus VARCHAR(15) NOT NULL
);

INSERT INTO Billing VALUES
(1,1001,300,'Paid'),
(2,1003,450,'Pending'),
(3,1004,200,'Pending'),
(4,1005,250,'Paid');


-- 5. Verify Database Records

SELECT 'Patients' AS TableName,
COUNT(*) AS TotalRecords FROM Patients

UNION ALL

SELECT 'Doctors', COUNT(*) FROM Doctors

UNION ALL

SELECT 'Appointments', COUNT(*) FROM Appointments

UNION ALL

SELECT 'Billing', COUNT(*) FROM Billing;