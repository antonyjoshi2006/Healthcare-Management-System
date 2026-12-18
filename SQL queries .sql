select * from Doctors;

select * from appointment where doctor_id = 1;

select * from appointment order by ap_date;

select name, specialization from doctors where name like'%a';

select * from departments where location between 'floor 1' and 'floor 3';



select age as 'years' from patients;

select concat (name,gender) as 'name and gender' from patients;

SELECT TIMESTAMPDIFF(DAY, ap_date, NOW())
FROM appointment;


SELECT SUM(doctor_id) FROM doctors;

SELECT avg(department_id) FROM departments;

SELECT name, age,
    CASE
        WHEN age < 18 THEN 'Child'
        WHEN age BETWEEN 18 AND 25 THEN 'Young Adult'
        WHEN age BETWEEN 26 AND 59 THEN 'Adult'
        ELSE 'Senior Citizen'
    END AS age_category
FROM patients;


SELECT COUNT(*) AS total_patients
FROM patients;

UPDATE appointment
SET status = 'completed'
WHERE appointment_id = 1;

SELECT * FROM appointment;

DELETE FROM appointment
WHERE appointment_id = 4;

SELECT * FROM appointment;

INSERT INTO patients (name, age, gender, phone_number)
VALUES ('Alex', 32, 'Male', '0987654321');

SELECT * FROM patients;

SELECT patients.name AS patient_name,
  doctors.name AS doctor_name,
  appointment.ap_date,
 appointment.status
FROM appointment
INNER JOIN patients
ON appointment.patient_id = patients.patient_id
INNER JOIN doctors
ON appointment.doctor_id = doctors.doctor_id;

SELECT patients.patient_id,
patients.name AS patient_name,appointment.ap_date,appointment.status
FROM patients
LEFT JOIN appointment ON patients.patient_id = appointment.patient_id;

SELECT doctors.doctor_id,doctors.name AS doctor_name,appointment.ap_date,appointment.status
FROM appointment
RIGHT JOIN doctors ON appointment.doctor_id = doctors.doctor_id;

SELECT doctors.doctor_id,
doctors.name AS doctor_name,
COUNT(appointment.appointment_id) AS total_appointments
FROM doctors LEFT JOIN appointment ON doctors.doctor_id = appointment.doctor_id 
GROUP BY doctors.doctor_id, doctors.name;

SELECT doctors.doctor_id,
doctors.name AS doctor_name,
COUNT(appointment.appointment_id) AS total_appointments
FROM doctors INNER JOIN appointment ON doctors.doctor_id = appointment.doctor_id 
GROUP BY doctors.doctor_id, doctors.name;


SELECT doctors.specialization,
       AVG(patients.age) AS average_age
FROM appointment INNER JOIN patients ON appointment.patient_id = patients.patient_id
INNER JOIN doctors ON appointment.doctor_id = doctors.doctor_id GROUP BY doctors.specialization;

