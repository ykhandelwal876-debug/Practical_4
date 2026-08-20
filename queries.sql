CREATE DATABASE hospital_db;

USE hospital_db;



CREATE TABLE Hospital (
    hospital_id INT PRIMARY KEY,
    hospital_name VARCHAR(100) NOT NULL,
    address VARCHAR(200),
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE
);



CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    hospital_id INT,

    FOREIGN KEY (hospital_id)
        REFERENCES Hospital(hospital_id)
);


CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    department_id INT,

    FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);



CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    address VARCHAR(200),
    blood_group VARCHAR(5)
);



CREATE TABLE Records (
    record_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    admission_date DATE,
    discharge_date DATE,
    disease VARCHAR(150),
    diagnosis VARCHAR(200),
    treatment VARCHAR(200),

    FOREIGN KEY (patient_id)
        REFERENCES Patient(patient_id),

    FOREIGN KEY (doctor_id)
        REFERENCES Doctor(doctor_id)
);


INSERT INTO Hospital
VALUES
(1, 'Sunrise Multispeciality Hospital',
    'Delhi', '9812345670', 'sunrise@gmail.com'),

(2, 'Green Valley Hospital',
    'Bangalore', '9812345671', 'greenvalley@gmail.com');


INSERT INTO Department
VALUES
(101, 'Cardiology', 'First Floor', 1),

(102, 'Neurology', 'Second Floor', 1),

(103, 'Dermatology', 'Third Floor', 1),

(104, 'Orthopedics', 'Ground Floor', 2),

(105, 'Pediatrics', 'First Floor', 2);



INSERT INTO Doctor
VALUES
(201, 'Dr. Arjun Mehta',
    'Cardiologist', '9111111111',
    'arjun@gmail.com', 101),

(202, 'Dr. Neha Kapoor',
    'Neurologist', '9111111112',
    'neha@gmail.com', 102),

(203, 'Dr. Sameer Joshi',
    'Dermatologist', '9111111113',
    'sameer@gmail.com', 103),

(204, 'Dr. Kavita Rao',
    'Orthopedic Surgeon', '9111111114',
    'kavita@gmail.com', 104),

(205, 'Dr. Rohit Singh',
    'Pediatrician', '9111111115',
    'rohit@gmail.com', 105);



INSERT INTO Patient
VALUES
(301, 'Ananya Sharma', 22, 'Female',
    '9222222221', 'Delhi', 'A+'),

(302, 'Vikram Patel', 40, 'Male',
    '9222222222', 'Bangalore', 'B+'),

(303, 'Sneha Verma', 28, 'Female',
    '9222222223', 'Jaipur', 'O+'),

(304, 'Rohan Gupta', 52, 'Male',
    '9222222224', 'Delhi', 'AB+'),

(305, 'Ishita Nair', 12, 'Female',
    '9222222225', 'Bangalore', 'O-');



INSERT INTO Records
VALUES
(401, 301, 201,
    '2026-08-02', '2026-08-06',
    'Chest Pain',
    'Mild cardiac condition',
    'Medication and regular monitoring'),

(402, 302, 202,
    '2026-08-04', '2026-08-09',
    'Severe Headache',
    'Migraine',
    'Medication and rest'),

(403, 303, 203,
    '2026-08-07', '2026-08-10',
    'Skin Allergy',
    'Allergic Dermatitis',
    'Antiallergic medication and ointment'),

(404, 304, 204,
    '2026-08-11', '2026-08-18',
    'Knee Pain',
    'Knee Joint Problem',
    'Surgery and physiotherapy'),

(405, 305, 205,
    '2026-08-13', '2026-08-15',
    'Fever',
    'Viral Fever',
    'Medication and observation');


SELECT * FROM Hospital;

SELECT * FROM Department;

SELECT * FROM Doctor;

SELECT * FROM Patient;

SELECT * FROM Records;