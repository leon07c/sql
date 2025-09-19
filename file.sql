
CREATE TABLE Patients (
patient_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
date_of_birth DATE,
phone_number VARCHAR(20) UNIQUE,
email VARCHAR(100) UNIQUE NOT NULL,
address VARCHAR(255)
);



CREATE TABLE Doctors (
doctor_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
phone_number VARCHAR(20),
email VARCHAR(100) UNIQUE NOT NULL
);



CREATE TABLE Specialties (
specialty_id INT AUTO_INCREMENT PRIMARY KEY,
specialty_name VARCHAR(100) UNIQUE NOT NULL
);



CREATE TABLE Doctor_Specialties (
doctor_id INT,
specialty_id INT,
PRIMARY KEY (doctor_id, specialty_id),
FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE,
FOREIGN KEY (specialty_id) REFERENCES Specialties(specialty_id) ON DELETE CASCADE
);



CREATE TABLE Appointments (
appointment_id INT AUTO_INCREMENT PRIMARY KEY,
patient_id INT NOT NULL,
doctor_id INT NOT NULL,
appointment_date DATE NOT NULL,
appointment_time TIME NOT NULL,
reason_for_visit TEXT,
status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
CONSTRAINT fk_doctor FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE
);


INSERT INTO Patients (first_name, last_name, date_of_birth, phone_number, email, address) VALUES
('James', 'kimani', '1990-05-15', '555-1234', 'james.kimani@gmail.com', '1112 kisumu ,kenya'),
('joy', 'omondi', '1985-08-22', '555-5678', 'joy.omondi@gmail.com', '0100 Naiobi , Kenya');

INSERT INTO Doctors (first_name, last_name, phone_number, email) VALUES
('Emily', 'tubo', '555-9876', 'emily.tubo@gmail.com'),
('Michael', 'njoonge', '555-4321', 'michael.njoonge@gmail.com');

INSERT INTO Specialties (specialty_name) VALUES
('General Practice'),
('Pediatrics'),
('Cardiology');

INSERT INTO Doctor_Specialties (doctor_id, specialty_id) VALUES
(1, 1), 
(2, 2); 

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit, status) VALUES
(1, 1, '2023-11-20', '10:00:00', 'Routine check-up', 'Scheduled'),
(2, 2, '2023-11-21', '14:30:00', 'Child wellness visit', 'Scheduled');