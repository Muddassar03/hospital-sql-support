# Hospital Database Troubleshooting Using SQL

## Overview

This project demonstrates SQL-based troubleshooting
of hospital application issues involving patient
appointments, duplicate bookings and billing records.

## Tools and Technologies

- SQL
- SQLite
- SQLite Fiddle

## Database Structure

| Table | Records |
|---|---:|
| Patients | 5 |
| Doctors | 3 |
| Appointments | 6 |
| Billing | 4 |

## Investigations Performed

- Investigated missing patient appointments.
- Retrieved related patient and clinician information.
- Detected potential duplicate appointments.
- Identified pending billing records.
- Calculated outstanding payment totals.
- Verified duplicate appointment IDs.

## Key Findings

- Identified a cancelled appointment for Patient ID 102.
- Detected two matching bookings for Patient ID 105.
- Identified two pending bills totalling SAR 650.

## SQL Skills Demonstrated

- SELECT and WHERE
- INNER JOIN
- GROUP BY and HAVING
- COUNT and SUM
- ORDER BY
- UNION ALL
- Primary and Foreign Keys
- Relational Database Design

## Project Files

- [Database Setup](01-setup.sql)
- [SQL Investigation Queries](02-investigations.sql)
- [Investigation Report](findings.md)

## How to Run

1. Open an empty SQLite database.
2. Execute 01-setup.sql.
3. Run the queries in 02-investigations.sql.
4. Review the investigation findings.

## Disclaimer

All records are fictional and created for training
purposes. No real patient information was used.

## Author

Muddassar Mohammed