-- Investigation 1
-- HSL-3: Missing Patient Appointment

SELECT AppointmentID,
       PatientID,
       VisitDay,
       BookingStatus
FROM Appointments
WHERE PatientID = 102;

-- Investigation 2
-- Retrieve patient, doctor and appointment details

SELECT
    a.AppointmentID,
    p.PatientName,
    d.DoctorName,
    d.Department,
    a.VisitDay,
    a.BookingStatus
FROM Appointments AS a

JOIN Patients AS p
ON p.PatientID = a.PatientID

JOIN Doctors AS d
ON d.DoctorID = a.DoctorID

ORDER BY a.AppointmentID;

-- Investigation 3
-- HSL-4: Duplicate Appointment Detection

SELECT
    PatientID,
    DoctorID,
    VisitDay,
    VisitTime,
    COUNT(*) AS BookingCount
FROM Appointments
WHERE BookingStatus = 'Booked'
GROUP BY
    PatientID,
    DoctorID,
    VisitDay,
    VisitTime
HAVING COUNT(*) > 1;

-- Investigation 4
-- HSL-5: Pending Billing Records

SELECT
    b.BillID,
    p.PatientName,
    b.AmountSAR,
    b.PaymentStatus
FROM Billing AS b

JOIN Appointments AS a
ON a.AppointmentID = b.AppointmentID

JOIN Patients AS p
ON p.PatientID = a.PatientID

WHERE b.PaymentStatus = 'Pending'

ORDER BY b.BillID;

-- Investigation 5
-- HSL-5: Total Pending Billing Amount

SELECT SUM(AmountSAR) AS TotalPendingSAR
FROM Billing
WHERE PaymentStatus = 'Pending';

-- Investigation 6
-- HSL-4: Verify Duplicate Appointment IDs

SELECT AppointmentID,
       PatientID,
       DoctorID,
       VisitDay,
       VisitTime,
       BookingStatus
FROM Appointments
WHERE PatientID = 105;