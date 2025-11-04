-- 1️⃣ Create Database
CREATE DATABASE medilink;
USE medilink;

-- 2️⃣ Create Tables

-- Patients / Users
CREATE TABLE app_user (
    userid INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    email VARCHAR(50) UNIQUE,
    phone VARCHAR(20)
);

-- Doctors
CREATE TABLE doctor (
    doctorid INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    specialty VARCHAR(50),
    phone VARCHAR(20),
    location VARCHAR(50)
);

-- Services provided by Doctors
CREATE TABLE service (
    serviceid INT PRIMARY KEY AUTO_INCREMENT,
    doctorid INT,
    servicename VARCHAR(50),
    duration INT,
    price DECIMAL(10,2),
    FOREIGN KEY (doctorid) REFERENCES doctor(doctorid)
);

-- Appointments
CREATE TABLE appointment (
    appointmentid INT PRIMARY KEY AUTO_INCREMENT,
    userid INT,
    serviceid INT,
    doctorid INT,
    appointment_date DATE,
    appointment_time TIME,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (userid) REFERENCES app_user(userid),
    FOREIGN KEY (serviceid) REFERENCES service(serviceid),
    FOREIGN KEY (doctorid) REFERENCES doctor(doctorid)
);

-- Payments
CREATE TABLE payment (
    paymentid INT PRIMARY KEY AUTO_INCREMENT,
    appointmentid INT,
    amount DECIMAL(10,2),
    payment_method ENUM('Cash','Card','UPI'),
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Paid','Pending') DEFAULT 'Pending',
    FOREIGN KEY (appointmentid) REFERENCES appointment(appointmentid)
);

-- 3️⃣ Insert Sample Data

-- Users
INSERT INTO app_user (name, email, phone) VALUES
('Abi', 'abi@gmail.com', '9876543210'),
('Rahul', 'rahul@gmail.com', '9988776655');

-- Doctors
INSERT INTO doctor (name, specialty, phone, location) VALUES
('Dr. Rajesh Singh', 'Dermatologist', '9112233445', 'Mumbai'),
('Dr. Neha Patel', 'Dentist', '9001122334', 'Delhi');

-- Services
INSERT INTO service (doctorid, servicename, duration, price) VALUES
(1, 'Skin Consultation', 30, 600.00),
(2, 'Dental Checkup', 45, 800.00);

-- Appointments
INSERT INTO appointment (userid, serviceid, doctorid, appointment_date, appointment_time) VALUES
(1, 1, 1, '2025-02-05', '10:00:00'),
(2, 2, 2, '2025-02-06', '14:30:00');

-- Payments
INSERT INTO payment (appointmentid, amount, payment_method, status) VALUES
(1, 600.00, 'Cash', 'Paid'),
(2, 800.00, 'Card', 'Pending');

-- 4️⃣ Useful Queries

-- View all appointments with names
SELECT a.appointmentid, u.name AS patient, d.name AS doctor, s.servicename, 
       a.appointment_date, a.appointment_time, a.status
FROM appointment a
JOIN app_user u ON a.userid = u.userid
JOIN doctor d ON a.doctorid = d.doctorid
JOIN service s ON a.serviceid = s.serviceid;

-- Total appointments per doctor
SELECT d.name, COUNT(a.appointmentid) AS total_appointments
FROM doctor d
LEFT JOIN appointment a ON d.doctorid = a.doctorid
GROUP BY d.name;

-- Revenue per doctor
SELECT d.name AS doctor, SUM(p.amount) AS total_revenue
FROM payment p
JOIN appointment a ON p.appointmentid = a.appointmentid
JOIN doctor d ON a.doctorid = d.doctorid
WHERE p.status = 'Paid'
GROUP BY d.name;
