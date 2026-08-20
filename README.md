Hospital Management System -- SQL Database Project
Project Overview
This project is a simple Hospital Management System developed using
SQL. It is designed to store and manage important hospital information
such as hospitals, departments, doctors, patients, and medical records.
The database uses primary keys and foreign keys to establish
relationships between different tables and maintain data consistency.
10 Key Points
1. Database Creation
The project begins by creating a database named `hospital_db`. The
`USE hospital_db` command selects this database so that all tables and
operations are performed inside it.
2. Hospital Management
The `Hospital` table stores basic information about hospitals, including
hospital ID, hospital name, address, phone number, and email address.
The `hospital_id` acts as the primary key and uniquely identifies each
hospital.
3. Department Management
The `Department` table stores information about different hospital
departments such as Cardiology, Neurology, Dermatology, Orthopedics, and
Pediatrics. The `hospital_id` is used as a foreign key to connect each
department with its respective hospital.
4. Doctor Management
The `Doctor` table contains details about doctors, including their name,
specialization, phone number, email, and department. The `department_id`
foreign key connects each doctor to a particular department.
5. Patient Management
The `Patient` table stores patient-related information such as patient
ID, name, age, gender, phone number, address, and blood group. Each
patient is uniquely identified using `patient_id`.
6. Medical Records
The `Records` table stores important medical information about patients.
It includes admission date, discharge date, disease, diagnosis, and
treatment. It also connects patients with the doctors who treated them.
7. Primary Keys
Primary keys are used throughout the database to uniquely identify
records. The primary keys are `hospital_id`, `department_id`,
`doctor_id`, `patient_id`, and `record_id`.
8. Foreign Keys and Relationships
Foreign keys create relationships between the tables. A hospital can
have multiple departments, a department can have multiple doctors, and
doctors can have multiple patient records. The `Records` table connects
patients and doctors.
9. Sample Data
The project contains sample data for two hospitals, five departments,
five doctors, five patients, and five medical records. This sample data
helps demonstrate how the database works and how information is
connected between tables.
10. Data Retrieval
At the end of the SQL script, `SELECT *` queries are used to display the
information stored in all five tables. These queries make it easy to
verify that the database and inserted records are working correctly.
Database Structure
``` text
Hospital
   |
   | 1 : Many
   v
Department
   |
   | 1 : Many
   v
Doctor
   |
   | 1 : Many
   v
Records
   ^
   |
   | Many : 1
Patient
```
Tables Used
Table        Main Purpose
---
Hospital     Stores hospital details
Department   Stores department details
Doctor       Stores doctor information
Patient      Stores patient information
Records      Stores admission and treatment records
Technologies Used
MySQL
SQL
Relational Database Management System (RDBMS)
How to Run
Open MySQL Workbench, MySQL Command Line, or another
MySQL-compatible SQL environment.
Copy the SQL script into the SQL editor.
Execute the database creation and table creation commands.
Execute the `INSERT` statements to add sample data.
Run the `SELECT` statements to view the stored data.
