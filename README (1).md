# Hospital Management System (HMS) – SQL Project

## Project Overview

This project demonstrates a relational Hospital Management System using MySQL. It manages patient information, hospital departments, doctors and appointments. The project demonstrates database design, data manipulation, SQL functions, joins and basic reporting.

## Objectives

- Store and manage patient, doctor and department records.
- Manage appointments and track appointment status.
- Establish relationships using primary and foreign keys.
- Retrieve and analyze hospital data using SQL queries.
- Practice CRUD operations and relational database concepts.

## Technologies Used

- MySQL
- SQL
- MySQL Workbench (recommended)

## Database Structure

**Database name:** `HMSsystem`

| Table | Columns | Description |
| --- | --- | --- |
| `patients` | patient_id (PK), name, age, gender, phone_number | Stores patient details |
| `departments` | department_id (PK), department_name, location | Stores hospital departments |
| `doctors` | doctor_id (PK), name, specialization, department_id (FK) | Stores doctor details |
| `appointment` | appointment_id (PK), patient_id (FK), doctor_id (FK), ap_date, status | Stores appointment records |

## Entity Relationships

```text
Departments (1) ───── (Many) Doctors
Doctors     (1) ───── (Many) Appointments
Patients    (1) ───── (Many) Appointments
```

Each table uses an auto-incrementing primary key. Foreign keys connect doctors to departments and appointments to patients and doctors.

## SQL Concepts Implemented

| Concept | Implementation |
| --- | --- |
| DDL | CREATE TABLE |
| DML | INSERT, UPDATE, DELETE |
| Data retrieval | SELECT, WHERE |
| Filtering and sorting | LIKE, BETWEEN, ORDER BY |
| Aliases | AS |
| String functions | CONCAT() |
| Date functions | TIMESTAMPDIFF(), NOW() |
| Aggregate functions | COUNT(), SUM(), AVG() |
| Conditional logic | CASE WHEN |
| Joins | INNER JOIN, LEFT JOIN, RIGHT JOIN |
| Grouping | GROUP BY |
| Constraints | PRIMARY KEY, FOREIGN KEY, AUTO_INCREMENT |

## Key Features

- Add and retrieve patient records.
- View doctors and their specializations.
- Filter appointments by doctor and sort by date.
- Update appointment status and delete appointment records.
- Categorize patients by age group.
- Display patient and doctor names alongside appointment details.
- Count appointments per doctor, including doctors without appointments.
- Calculate average patient age by doctor specialization for recorded appointments.

## Example SQL Queries

### View all patients

```sql
SELECT * FROM patients;
```

### Count appointments per doctor

```sql
SELECT doctors.doctor_id,
       doctors.name AS doctor_name,
       COUNT(appointment.appointment_id) AS total_appointments
FROM doctors
LEFT JOIN appointment
    ON doctors.doctor_id = appointment.doctor_id
GROUP BY doctors.doctor_id, doctors.name;
```

### Display appointment details

```sql
SELECT patients.name AS patient_name,
       doctors.name AS doctor_name,
       appointment.ap_date,
       appointment.status
FROM appointment
INNER JOIN patients
    ON appointment.patient_id = patients.patient_id
INNER JOIN doctors
    ON appointment.doctor_id = doctors.doctor_id;
```

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Connect to your MySQL server.
3. Create and select the database:

   ```sql
   CREATE DATABASE IF NOT EXISTS HMSsystem;
   USE HMSsystem;
   ```

4. Open your project SQL script in MySQL Workbench.
5. Execute the table creation and insertion statements in their original order.
6. Run the remaining queries to explore and analyze the data.

Use a fresh database for the initial execution. Running the entire script repeatedly may cause existing-table or duplicate-key errors. Use the same lowercase table names consistently for compatibility across MySQL environments.

## Sample Data and Expected Results

The initial dataset contains four patients, four doctors, four departments and four appointments. After executing the supplied update, delete and insert operations, the database contains five patients and three appointments. The LEFT JOIN appointment count includes doctors with zero appointments, whereas the INNER JOIN excludes them.

## Future Enhancements

- Add billing, prescriptions and medical history tables.
- Introduce appointment scheduling with time slots.
- Add NOT NULL and validation constraints.
- Standardize appointment status values.
- Implement user authentication and role-based access.
- Develop a frontend interface and reporting dashboard.

## Learning Outcomes

This project provides practical experience in relational database design, SQL query writing, CRUD operations, table relationships, aggregate functions and data analysis.

## Conclusion

The Hospital Management System demonstrates how MySQL can organize and retrieve related hospital data efficiently. It is an educational database project and is not intended for production use with real patient information.
