CREATE DATABASE Healthcare;
use healthcare;
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    age INT,
    gender VARCHAR(20)
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(150) NOT NULL,
    specialization VARCHAR(100) NOT NULL
);

CREATE TABLE hospitals (
    hospital_id INT PRIMARY KEY,
    hospital_name VARCHAR(200) NOT NULL,
    location VARCHAR(150)
);

CREATE TABLE diagnoses (
    diagnosis_id INT PRIMARY KEY,
    diagnosis_name VARCHAR(255) NOT NULL
);

CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    treatment_name VARCHAR(255) NOT NULL
);

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    hospital_id INT,
    diagnosis_id INT,
    treatment_id INT,
    admission_date DATE,
    discharge_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id),
    FOREIGN KEY (diagnosis_id) REFERENCES diagnoses(diagnosis_id),
    FOREIGN KEY (treatment_id) REFERENCES treatments(treatment_id)
);

CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    admission_id INT,
    bill_amount DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);


INSERT INTO patients VALUES
(11, 'John Smith', 45, 'Male'),
(12, 'Emily Johnson', 32, 'Female'),
(13, 'Michael Brown', 58, 'Male'),
(14, 'Sophia Williams', 27, 'Female'),
(15, 'David Miller', 65, 'Male'),
(16, 'Olivia Davis', 41, 'Female'),
(17, 'James Wilson', 52, 'Male'),
(18, 'Emma Anderson', 36, 'Female'),
(19, 'Robert Taylor', 70, 'Male'),
(20, 'Ava Thomas', 29, 'Female');

INSERT INTO doctors
VALUES
(1, 'Dr. James Carter', 'Cardiology'),
(2, 'Dr. Sarah Wilson', 'Neurology'),
(3, 'Dr. Robert Anderson', 'Orthopedics'),
(4, 'Dr. Jennifer Brown', 'Pediatrics'),
(5, 'Dr. William Davis', 'Dermatology');

INSERT INTO hospitals (hospital_id, hospital_name)
VALUES
(1, 'Central Clinic'),
(2, 'Riverbank Medical Center'),
(3, 'Sunrise Hospital'),
(4, 'Metro Health'),
(5, 'Wellness Center'),
(6, 'Lakeside Clinic'),
(7, 'City Hospital'),
(8, 'Northern Health'),
(9, 'Greenfield Medical'),
(10, 'Southwest Hospital');


INSERT INTO diagnoses VALUES
(1, 'Pneumonia'),
(2, 'Hypertension'),
(3, 'Asthma'),
(4, 'Heart Disease'),
(5, 'Liver Cirrhosis'),
(6, 'Kidney Disease'),
(7, 'Diabetes'),
(8, 'Arthritis'),
(9, 'Migraine'),
(10, 'Anemia');

INSERT INTO treatments VALUES
(1, 'Oxygen Therapy'),
(2, 'Medication'),
(3, 'Inhalers'),
(4, 'Radiation Therapy'),
(5, 'Surgery');

SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO admissions VALUES
(1, 1, 1, 1, 1, 1, '2024-01-05', '2024-01-12'),
(2, 2, 2, 2, 2, 2, '2024-01-10', '2024-01-18'),
(3, 3, 3, 3, 3, 3, '2024-01-15', '2024-01-22'),
(4, 4, 4, 4, 4, 4, '2024-02-01', '2024-02-15'),
(5, 5, 5, 5, 5, 5, '2024-02-10', '2024-02-20'),
(6, 6, 1, 6, 2, 6, '2024-02-15', '2024-02-25'),
(7, 7, 2, 7, 2, 7, '2024-03-01', '2024-03-10'),
(8, 8, 3, 3, 3, 8, '2024-03-05', '2024-03-15'),
(9, 9, 4, 1, 1, 9, '2024-03-10', '2024-03-20'),
(10, 10, 5, 2, 2, 10, '2024-03-15', '2024-03-25');

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO billing
VALUES
(21, 1, 1, 78000.00),
(22, 2, 2, 76500.00),
(23, 3, 3, 77000.00),
(24, 4, 4, 76000.00),
(25, 5, 5, 77500.00),
(26, 6, 6, 78000.00),
(27, 7, 7, 76500.00),
(28, 8, 8, 77000.00),
(29, 9, 9, 76000.00),
(30, 10, 10, 77500.00);

#Get all patients with Kidney Disease
SELECT 
    p.patient_id,
    p.name,
    p.age,
    p.gender,
    t.treatment_name,
    d.doctor_name,
    b.bill_amount
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN diagnoses dg ON a.diagnosis_id = dg.diagnosis_id
JOIN treatments t ON a.treatment_id = t.treatment_id
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN billing b ON a.admission_id = b.admission_id
WHERE dg.diagnosis_name = 'Kidney Disease';

#Total bill amount by hospital
SELECT 
    h.hospital_name,
    SUM(b.bill_amount) AS total_bill
FROM hospitals h
JOIN admissions a 
    ON h.hospital_id = a.hospital_id
JOIN billing b 
    ON a.admission_id = b.admission_id
GROUP BY h.hospital_name;

#Patients discharged after a specific date
SELECT 
    p.patient_id,
    p.name,
    dg.diagnosis_name,
    a.discharge_date
FROM patients p
JOIN admissions a 
    ON p.patient_id = a.patient_id
JOIN diagnoses dg 
    ON a.diagnosis_id = dg.diagnosis_id
WHERE a.discharge_date > '2024-01-01';

#Average age of patients by treatment
SELECT 
    t.treatment_name,
    AVG(p.age) AS average_age
FROM patients p
JOIN admissions a 
    ON p.patient_id = a.patient_id
JOIN treatments t 
    ON a.treatment_id = t.treatment_id
GROUP BY t.treatment_name;

#Patients with the highest bill amount
SELECT 
    p.patient_id,
    p.name,
    b.bill_amount
FROM patients p
JOIN billing b 
    ON p.patient_id = b.patient_id
ORDER BY b.bill_amount DESC
LIMIT 5;