

USE HMSsystem;

-- 1. Patients Table

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30),
    age INT,
    gender VARCHAR(30),
    phone_number VARCHAR(20)
);

INSERT INTO patients
(patient_id, name, age, gender, phone_number)
VALUES
(1,'Josh',29,'Male','0976812312'),
(2,'ShahRukh',24,'Male','0956812876'),
(3,'Sana',25,'Female','0076812546'),
(4,'Mariam',28,'Female','0512312312');

SELECT * FROM patients;


-- 2. Departments Table

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(30),
    location VARCHAR(30)
);

INSERT INTO departments
(department_id, department_name, location)
VALUES
(1,'Cardiology','Floor 1'),
(2,'Dermatology','Floor 2'),
(3,'Neurology','Floor 3'),
(4,'Oncology','Floor 4');

SELECT * FROM departments;


-- 3. Doctors Table

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30),
    specialization VARCHAR(30),
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

INSERT INTO doctors
(doctor_id, name, specialization, department_id)
VALUES
(1,'James','Cardiology',1),
(2,'Sara','Dermatology',2),
(3,'Kiran','Neurology',3),
(4,'Joyal','Oncology',4);

SELECT * FROM doctors;


-- 4. Appointment Table

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    ap_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
);

INSERT INTO appointment
(appointment_id, patient_id, doctor_id, ap_date, status)
VALUES
(1,1,2,'2026-12-20','Scheduled'),
(2,3,1,'2026-12-25','Scheduled'),
(3,2,4,'2026-12-05','Completed'),
(4,4,3,'2026-12-01','Completed');

SELECT * FROM appointment;