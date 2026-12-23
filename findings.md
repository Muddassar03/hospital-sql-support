# Hospital SQL Investigation Report

## Project Overview

This project demonstrates hospital application
troubleshooting using SQL and fictional data.

## Database Summary

- Patients: 5
- Doctors: 3
- Appointments: 6
- Billing records: 4
- Total records: 18

## Investigation 1 - Missing Appointment

Ticket: HSL-3

Patient ID 102 was investigated using SQL.
Appointment 1002 was identified as Cancelled.

This explained its absence from the booked
appointment list.

## Investigation 2 - Patient and Doctor Details

Used SQL JOIN to retrieve appointment details
from three related database tables.

Successfully retrieved six appointment records.

## Investigation 3 - Duplicate Appointments

Ticket: HSL-4

Used GROUP BY, COUNT and HAVING to identify
potential duplicate appointments.

Patient ID: 105
Doctor ID: 2
Booking count: 2

## Investigation 4 - Pending Billing Records

Ticket: HSL-5

Identified two pending billing records.

- Bill ID 2: SAR 450
- Bill ID 3: SAR 200

## Investigation 5 - Total Outstanding Payments

Used the SUM function to calculate the total
pending billing amount.

Total: SAR 650

## Investigation 6 - Duplicate Verification

Verified two appointment IDs associated
with the same booking slot.

- Appointment ID: 1005
- Appointment ID: 1006

Recommended scheduling team verification
before any database modification.

## Conclusion

Successfully performed six read-only SQL
investigations across four related tables.

All records were fictional and used
for training purposes.