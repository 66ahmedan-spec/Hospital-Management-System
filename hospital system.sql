CREATE DATABASE HospitalManagementSystem;

USE HospitalManagementSystem;

-- ================= HR =======================
-- == 1==
create table Department (
id int primary key auto_increment ,
name varchar (100),
description varchar (100) ,
location varchar (100),
phone_number varchar (11),
 created_at datetime ,
 status enum ('open','closed') not null default 'open'
 );
 
 INSERT INTO Department
    (Name, description, location, phone_number, created_at, Status)
VALUES
    ('Emergency', 'Emergency and urgent medical care', 'Ground Floor', '01012345678', '2026-09-21 08:00:00', 'open'),

    ('Cardiology', 'Heart and cardiovascular diseases', 'First Floor', '01023456789', '2026-09-21 08:15:00', 'open'),

    ('Pediatrics', 'Medical care for children', 'Second Floor', '01034567890', '2026-09-21 08:30:00', 'open'),

('Surgery', 'Surgical procedures and operations', 'Third Floor', '01045678901', '2026-09-21 08:45:00', 'open'),

('Internal Medicine', 'Diagnosis and treatment of internal diseases', 'First Floor', '01056789012', '2026-09-21 09:00:00', 'open'),

('Orthopedics', 'Bones, joints and musculoskeletal treatment', 'Second Floor', '01067890123', '2026-09-21 09:15:00', 'open'),

('Radiology', 'Medical imaging and radiology services', 'Ground Floor', '01078901234', '2026-09-21 09:30:00', 'open'),

('Laboratory', 'Medical tests and laboratory analysis', 'Ground Floor', '01089012345', '2026-09-21 09:45:00', 'open'),

('Pharmacy', 'Medication dispensing and pharmacy services', 'Ground Floor', '01090123456', '2026-09-21 10:00:00', 'open'),

('Dental', 'Dental care and oral health services', 'Second Floor', '01101234567', '2026-09-21 10:15:00', 'closed');
    select * from Department ;
    -- ==== 2  ==
create table employees (
id int primary key auto_increment ,
name varchar (100),
gender enum ('male','female'),
phone_number varchar (100),
email varchar (100),
job_title varchar (100),
hire_date date ,
status enum ('active','inactive','on_leave'),
salary double ,
created_at date ,
Department_id int,
foreign key (Department_id)  references Department(id)
on update cascade
) ;
INSERT INTO employees
(name, gender, phone_number, email, job_title, hire_date, status, salary, created_at, Department_id)VALUES
('Ahmed Hassan Ali', 'male', '01010000001', 'ahmed.hassan@hospital.com', 'Doctor', '2021-03-15', 'active', 25000, '2026-09-21', 2),

('Sara Mohamed Ali', 'female', '01010000002', 'sara.mohamed@hospital.com', 'Nurse', '2022-06-10', 'active', 12000, '2026-09-21', 1),

('Mohamed Khaled Samir', 'male', '01010000003', 'mohamed.khaled@hospital.com', 'Department Head', '2020-01-20', 'active', 30000, '2026-09-21', 4),

('Mariam Ahmed Hassan', 'female', '01010000004', 'mariam.ahmed@hospital.com', 'Receptionist', '2023-02-05', 'active', 8000, '2026-09-21', 1),

('Omar Tarek Mahmoud', 'male', '01010000005', 'omar.tarek@hospital.com', 'Accountant', '2021-09-12', 'active', 11000, '2026-09-21', 5),

('Nour Ahmed Youssef', 'female', '01010000006', 'nour.ahmed@hospital.com', 'Nurse', '2023-11-01', 'active', 11500, '2026-09-21', 3),

('Karim Mostafa Ali', 'male', '01010000007', 'karim.mostafa@hospital.com', 'Doctor', '2021-07-18', 'active', 23000, '2026-09-21', 5),

('Salma Hany Adel', 'female', '01010000008', 'salma.hany@hospital.com', 'Receptionist', '2024-05-22', 'active', 8000, '2026-09-21', 2),

('Hany Mahmoud Fathy', 'male', '01010000009', 'hany.mahmoud@hospital.com', 'Maintenance Technician', '2022-10-08', 'active', 7500, '2026-09-21', 6),

('Aya Mostafa Ibrahim', 'female', '01010000010', 'aya.mostafa@hospital.com', 'Doctor', '2022-12-14', 'on_leave', 24000, '2026-09-21', 7),

('Youssef Ahmed Khalil', 'male', '01010000011', 'youssef.ahmed@hospital.com', 'Doctor', '2020-08-11', 'active', 27000, '2026-09-21', 2),

('Heba Mahmoud Adel', 'female', '01010000012', 'heba.mahmoud@hospital.com', 'Nurse', '2023-04-18', 'active', 11000, '2026-09-21', 2),

('Mostafa Samir Hassan', 'male', '01010000013', 'mostafa.samir@hospital.com', 'Doctor', '2019-11-25', 'active', 28000, '2026-09-21', 4),

('Dina Ahmed Fathy', 'female', '01010000014', 'dina.ahmed@hospital.com', 'Nurse', '2024-01-15', 'active', 10500, '2026-09-21', 4),

('Mahmoud Tarek Ali', 'male', '01010000015', 'mahmoud.tarek@hospital.com', 'Department Head', '2018-05-20', 'active', 29000, '2026-09-21', 5),

('Reem Khaled Samir', 'female', '01010000016', 'reem.khaled@hospital.com', 'Nurse', '2022-09-08', 'active', 12500, '2026-09-21', 6),

('Khaled Mohamed Hassan', 'male', '01010000017', 'khaled.mohamed@hospital.com', 'Doctor', '2021-01-12', 'active', 24000, '2026-09-21', 6),

('Menna Ahmed Youssef', 'female', '01010000018', 'menna.ahmed@hospital.com', 'Nurse', '2023-08-27', 'active', 11000, '2026-09-21', 7),

('Amr Nabil Mahmoud', 'male', '01010000019', 'amr.nabil@hospital.com', 'Radiology Technician', '2020-06-16', 'active', 13000, '2026-09-21', 7),

('Farah Mostafa Ali', 'female', '01010000020', 'farah.mostafa@hospital.com', 'Laboratory Technician', '2022-03-30', 'active', 12500, '2026-09-21', 8),

('Hassan Ahmed Omar', 'male', '01010000021', 'hassan.ahmed@hospital.com', 'Pharmacist', '2021-10-05', 'active', 15000, '2026-09-21', 9),

('Rania Tarek Mahmoud', 'female', '01010000022', 'rania.tarek@hospital.com', 'Pharmacist', '2023-07-19', 'active', 14000, '2026-09-21', 9),

('Ibrahim Khaled Adel', 'male', '01010000023', 'ibrahim.khaled@hospital.com', 'Doctor', '2019-02-14', 'active', 26000, '2026-09-21', 3),

('Aya Samir Hassan', 'female', '01010000024', 'aya.samir@hospital.com', 'Nurse', '2024-03-11', 'active', 10000, '2026-09-21', 3),

('Tamer Mahmoud Ali', 'male', '01010000025', 'tamer.mahmoud@hospital.com', 'Laboratory Technician', '2022-11-09', 'active', 12000, '2026-09-21', 8),

('Hoda Ahmed Khaled', 'female', '01010000026', 'hoda.ahmed@hospital.com', 'Receptionist', '2023-05-17', 'active', 8000, '2026-09-21', 10),

('Sherif Mostafa Nabil', 'male', '01010000027', 'sherif.mostafa@hospital.com', 'Department Head', '2018-09-22', 'active', 31000, '2026-09-21', 7),

('Nada Mohamed Fathy', 'female', '01010000028', 'nada.mohamed@hospital.com', 'Nurse', '2024-06-03', 'active', 10500, '2026-09-21', 10),

('Walid Hassan Tarek', 'male', '01010000029', 'walid.hassan@hospital.com', 'Doctor', '2020-12-01', 'inactive', 22000, '2026-09-21', 10),

('Laila Ahmed Samir', 'female', '01010000030', 'laila.ahmed@hospital.com', 'Nurse', '2023-10-12', 'active', 11500, '2026-09-21', 1);

select * from employees ; 
-- ==== 3 ==
CREATE TABLE doctors
(
    Employee_id INT PRIMARY KEY,
Medical_License_Number VARCHAR(50) ,
Specialization VARCHAR(100) ,
Qualification VARCHAR(100) ,
Years_of_Experience INT ,
Consultation_Fee DECIMAL(10,2),
FOREIGN KEY (Employee_id)
REFERENCES employees(id)
ON UPDATE CASCADE
);
 INSERT INTO doctors
(Employee_id,Medical_License_Number,Specialization,Qualification,Years_of_Experience,Consultation_Fee)
VALUES
(1,'MED-10001','Cardiology','MBBS',8,500.00),
(7,'MED-10002','Internal Medicine','Master''s Degree',10,600.00),
(10,'MED-10003','Radiology','MBBS',7,550.00),
(11,'MED-10004','Cardiology','PhD',12,750.00),
(13,'MED-10005','Surgery','Master''s Degree',15,900.00),
(17,'MED-10006','Orthopedics','MBBS',11,700.00),
(23,'MED-10007','Pediatrics','Master''s Degree',9,600.00),
(29,'MED-10008','Dental','MBBS',6,450.00);
select * from doctors ;
create view doctors_details as
SELECT
employees.name AS Doctor_Name,
doctors.Medical_License_Number,
doctors.Specialization,
doctors.Qualification,
doctors.Years_of_Experience,
doctors.Consultation_Fee
FROM employees
JOIN doctors
ON employees.id=doctors.Employee_id;
select * from doctors_details ;

DELIMITER //

CREATE PROCEDURE GetDoctorInfo(IN DoctorName VARCHAR(100))
BEGIN

SELECT
e.name AS Doctor_Name,
d.Specialization,
d.Consultation_Fee
FROM employees e
JOIN doctors d
ON e.id = d.Employee_id
WHERE e.name = DoctorName;

END //

DELIMITER ;
call GetDoctorInfo('Walid Hassan Tarek') ;
-- ====== 4 ==========
CREATE TABLE nurses
(
Employee_id INT PRIMARY KEY,
Nursing_License_Number VARCHAR(50) ,
Qualification VARCHAR(100) ,
Years_of_Experience INT ,
Shift VARCHAR(50),
FOREIGN KEY(Employee_id)
REFERENCES employees(id)
ON UPDATE CASCADE
);
INSERT INTO nurses
(Employee_id,Nursing_License_Number,Qualification,Years_of_Experience,Shift)
VALUES
(2,'NUR-20001','Bachelor of Nursing',5,'Morning'),
(6,'NUR-20002','Bachelor of Nursing',4,'Evening'),
(12,'NUR-20003','Nursing Diploma',7,'Night'),
(14,'NUR-20004','Bachelor of Nursing',6,'Morning'),
(16,'NUR-20005','Bachelor of Nursing',8,'Evening'),
(18,'NUR-20006','Bachelor of Nursing',3,'Night'),
(24,'NUR-20007','Nursing Diploma',5,'Morning'),
(28,'NUR-20008','Bachelor of Nursing',4,'Evening'),
(30,'NUR-20009','Bachelor of Nursing',6,'Night');
select  * from nurses ; 
-- ===== 5 ========
CREATE TABLE doctor_schedules
(
id INT AUTO_INCREMENT PRIMARY KEY,
Doctor_id INT ,
Day_of_Week ENUM('Saturday','Sunday','Monday','Tuesday','Wednesday','Thursday','Friday') NOT NULL,
Start_Time TIME ,
End_Time TIME ,
Room_Number VARCHAR(20),
FOREIGN KEY(Doctor_id)REFERENCES doctors(Employee_id)
ON UPDATE CASCADE
);
INSERT INTO doctor_schedules
(Doctor_id,Day_of_Week,Start_Time,End_Time,Room_Number)
VALUES
(1,'Saturday','09:00:00','14:00:00','C101'),
(1,'Tuesday','09:00:00','14:00:00','C101'),
(7,'Sunday','10:00:00','15:00:00','IM201'),
(7,'Wednesday','10:00:00','15:00:00','IM201'),
(10,'Monday','09:00:00','13:00:00','R301'),
(10,'Thursday','09:00:00','13:00:00','R301'),
(11,'Saturday','14:00:00','19:00:00','C102'),
(11,'Tuesday','14:00:00','19:00:00','C102'),
(13,'Sunday','08:00:00','13:00:00','S401'),
(13,'Wednesday','08:00:00','13:00:00','S401'),
(17,'Monday','10:00:00','16:00:00','O501'),
(17,'Thursday','10:00:00','16:00:00','O501'),
(23,'Saturday','09:00:00','14:00:00','P201'),
(23,'Tuesday','09:00:00','14:00:00','P201'),
(29,'Sunday','11:00:00','16:00:00','D101'),
(29,'Wednesday','11:00:00','16:00:00','D101')
;
select * from doctor_schedules ;
 
 DELIMITER //

CREATE PROCEDURE GetDoctorSchedule(IN DoctorName VARCHAR(100))
BEGIN
    SELECT
e.name AS Doctor_Name,
d.Specialization,
d.Consultation_Fee,
ds.Day_of_Week,
ds.Start_Time,
ds.End_Time,
ds.Room_Number
FROM employees e
JOIN doctors d
ON e.id = d.Employee_id
JOIN doctor_schedules ds
ON d.Employee_id = ds.Doctor_id
WHERE e.name = DoctorName;
END //
DELIMITER ;
call GetDoctorSchedule ('Ibrahim Khaled Adel') ;
-- =================== patients ===============================
-- ======= 6 ============
CREATE TABLE patients
(
id INT AUTO_INCREMENT PRIMARY KEY,
Full_Name VARCHAR(100) ,
Gender ENUM('Male','Female') ,
Date_of_Birth DATE  ,
Phone_Number VARCHAR(20) ,
Email VARCHAR(100) ,
Address VARCHAR(200),
Blood_Type VARCHAR(5),
Created_At DATETIME 
);
INSERT INTO patients
(Full_Name,Gender,Date_of_Birth,Phone_Number,Email,Address,Blood_Type,Created_At)
VALUES
('Ahmed Mohamed Ali','Male','1995-04-12','01210000001','ahmed.patient@gmail.com','Nasr City','A+','2026-09-21 10:00:00'),
('Mona Hassan Ahmed','Female','1988-09-25','01210000002','mona.patient@gmail.com','Heliopolis','O+','2026-09-21 10:15:00'),
('Omar Khaled Samir','Male','2001-01-18','01210000003','omar.patient@gmail.com','Maadi','B+','2026-09-21 10:30:00'),
('Sara Mahmoud Ali','Female','1992-07-03','01210000004','sara.patient@gmail.com','New Cairo','AB+','2026-09-21 10:45:00'),
('Youssef Ahmed Hassan','Male','1979-11-20','01210000005','youssef.patient@gmail.com','Dokki','A-','2026-09-21 11:00:00'),
('Nour Tarek Mohamed','Female','1999-05-14','01210000006','nour.patient@gmail.com','Zamalek','O-','2026-09-21 11:15:00'),
('Karim Mostafa Ali','Male','1985-08-30','01210000007','karim.patient@gmail.com','Nasr City','B-','2026-09-21 11:30:00'),
('Heba Ahmed Mahmoud','Female','2003-02-10','01210000008','heba.patient@gmail.com','New Cairo','A+','2026-09-21 11:45:00'),
('Mahmoud Samir Fathy','Male','1972-12-05','01210000009','mahmoud.patient@gmail.com','Giza','O+','2026-09-21 12:00:00'),
('Salma Khaled Hassan','Female','1996-10-22','01210000010','salma.patient@gmail.com','Shorouk','AB-','2026-09-21 12:15:00')
;
select * from patients;
show tables ;
-- ========== 7 ===========
CREATE TABLE patient_contacts
(
Contact_id INT AUTO_INCREMENT PRIMARY KEY,
Patient_id INT ,
Contact_Name VARCHAR(100) ,
Relationship VARCHAR(50) ,
Phone_Number VARCHAR(20) ,
Address VARCHAR(255),
FOREIGN KEY(Patient_id)  REFERENCES patients(id)
);
INSERT INTO patient_contacts
(Patient_id,Contact_Name,Relationship,Phone_Number,Address)
VALUES
(1,'Mohamed Hassan','Father','01010000001','Nasr City'),
(1,'Sara Hassan','Mother','01010000002','Nasr City'),
(2,'Ahmed Ali','Brother','01010000003','Heliopolis'),
(3,'Mona Ibrahim','Wife','01010000004','Maadi'),
(4,'Khaled Mahmoud','Father','01010000005','New Cairo'),
(5,'Nadia Mahmoud','Mother','01010000006','New Cairo'),
(6,'Omar Samir','Brother','01010000007','Dokki'),
(7,'Hany Adel','Husband','01010000008','Giza'),
(8,'Laila Hassan','Mother','01010000009','Nasr City'),
(9,'Mahmoud Youssef','Father','01010000010','Maadi');
select * from patient_contacts ;
-- ========== 8 ============
CREATE TABLE patient_insurance
(
    Insurance_id INT AUTO_INCREMENT PRIMARY KEY,
    Patient_id INT ,
    Insurance_Company VARCHAR(100) ,
    Policy_Number VARCHAR(50) ,
    Insurance_Type VARCHAR(50) ,
    Start_Date DATE,
    End_Date DATE ,
    FOREIGN KEY (Patient_id)REFERENCES patients(id)
    ON UPDATE CASCADE 
);
INSERT INTO patient_insurance
(Patient_id, Insurance_Company, Policy_Number, Insurance_Type, Start_Date, End_Date)
VALUES
(1, 'Misr Insurance', 'POL-10001', 'Medical', '2026-01-01', '2026-12-31'),
(2, 'Allianz Egypt', 'POL-10002', 'Private', '2026-02-01', '2027-01-31'),
(3, 'AXA Egypt', 'POL-10003', 'Medical', '2026-03-01', '2027-02-28'),
(4, 'Misr Life Insurance', 'POL-10004', 'Private', '2026-01-15', '2026-12-31'),
(5, 'Allianz Egypt', 'POL-10005', 'Medical', '2026-04-01', '2027-03-31'),
(6, 'AXA Egypt', 'POL-10006', 'Private', '2026-02-15', '2027-02-14'),
(7, 'Misr Insurance', 'POL-10007', 'Medical', '2026-05-01', '2027-04-30'),
(8, 'Misr Life Insurance', 'POL-10008', 'Private', '2026-03-15', '2027-03-14'),
(9, 'Allianz Egypt', 'POL-10009', 'Medical', '2026-06-01', '2027-05-31'),
(10, 'AXA Egypt', 'POL-10010', 'Private', '2026-01-01', '2026-12-31');
select * from patient_insurance  ;
-- ============= 9 ===================
CREATE TABLE appointments
(
id INT AUTO_INCREMENT PRIMARY KEY,
Patient_id INT ,
Doctor_id INT ,
Appointment_Date DATE ,
Appointment_Time TIME ,
Status ENUM('Scheduled','Completed','Cancelled') NOT NULL DEFAULT 'Scheduled',
Reason VARCHAR(255),
    
FOREIGN KEY (Patient_id)
REFERENCES patients(id)
ON UPDATE CASCADE,        
FOREIGN KEY (Doctor_id)
REFERENCES doctors(Employee_id)
ON UPDATE CASCADE
       
);
INSERT INTO appointments
(Patient_id, Doctor_id, Appointment_Date, Appointment_Time, Status, Reason)
VALUES
(1, 1, '2026-09-22', '09:00:00', 'Scheduled', 'Regular Checkup'),
(2, 7, '2026-09-22', '10:00:00', 'Scheduled', 'Follow-up'),
(3, 11, '2026-09-22', '14:00:00', 'Scheduled', 'Chest Pain'),
(4, 13, '2026-09-23', '08:30:00', 'Scheduled', 'Surgery Consultation'),
(5, 17, '2026-09-23', '10:30:00', 'Scheduled', 'Knee Pain'),
(6, 23, '2026-09-23', '09:00:00', 'Completed', 'Child Checkup'),
(7, 10, '2026-09-24', '09:30:00', 'Scheduled', 'Radiology Consultation'),
(8, 1, '2026-09-24', '11:00:00', 'Scheduled', 'Heart Checkup'),
(9, 7, '2026-09-24', '12:00:00', 'Cancelled', 'Routine Follow-up'),
(10, 29, '2026-09-25', '11:00:00', 'Scheduled', 'Dental Checkup'); 
select * from appointments ;
-- ============= 10 ===================
CREATE TABLE medical_records
(
id INT AUTO_INCREMENT PRIMARY KEY,
Patient_id INT,
Doctor_id INT ,
Appointment_id INT ,
Visit_Date DATE ,
Symptoms TEXT,
Diagnosis_Summary TEXT,
Treatment_Summary TEXT,
Notes TEXT,

FOREIGN KEY(Patient_id)REFERENCES patients(id)
ON UPDATE CASCADE
,
FOREIGN KEY(Doctor_id)
REFERENCES doctors(Employee_id)
ON UPDATE CASCADE
,
FOREIGN KEY(Appointment_id)
REFERENCES appointments(id)
ON UPDATE CASCADE
); 
INSERT INTO medical_records
(Patient_id,Doctor_id,Appointment_id,Visit_Date,Symptoms,Diagnosis_Summary,Treatment_Summary,Notes)
VALUES
(1,1,1,'2026-09-22','Headache and fatigue','Mild headache','Rest and hydration','Follow-up if symptoms continue'),
(2,7,2,'2026-09-22','Abdominal pain','Gastritis','Medication and diet control','Avoid spicy food'),
(3,11,3,'2026-09-22','Chest pain','Chest pain under evaluation','ECG and further tests','Patient advised to rest'),
(4,13,4,'2026-09-23','Abdominal discomfort','Surgical condition suspected','Further surgical evaluation','Prepare for additional tests'),
(5,17,5,'2026-09-23','Knee pain','Knee inflammation','Pain relief and physiotherapy','Avoid heavy activity'),
(6,23,6,'2026-09-23','Fever and cough','Common childhood infection','Medication and fluids','Child should be monitored'),
(7,10,7,'2026-09-24','Back pain','Possible musculoskeletal problem','Further radiology evaluation','Radiology consultation completed'),
(8,1,8,'2026-09-24','Palpitations','Heart symptoms under evaluation','ECG and cardiology follow-up','Monitor symptoms'),
(9,7,9,'2026-09-24','Stomach discomfort','Routine follow-up','Continue previous treatment','Appointment was cancelled'),
(10,29,10,'2026-09-25','Tooth pain','Dental examination required','Dental treatment recommended','Schedule dental procedure');
select * from medical_records ;
-- ==================== Accommodation and Rooms ================
-- =========== 11 =================
CREATE TABLE rooms
(
id INT AUTO_INCREMENT PRIMARY KEY,
Number VARCHAR(20) NOT NULL UNIQUE,
Type ENUM('Emergency','General','Private','ICU','Operating Room') ,
Department_id INT ,
Floor_Number INT ,
Status ENUM('Available','Occupied','Maintenance') NOT NULL DEFAULT 'Available',
FOREIGN KEY (Department_id)
REFERENCES Department(id)
ON UPDATE CASCADE
);
INSERT INTO rooms
(Number, Type, Department_id, Floor_Number, Status)
VALUES
('ER-101', 'Emergency', 1, 1, 'Available'),
('ER-102', 'Emergency', 1, 1, 'Occupied'),
('CR-201', 'General', 2, 2, 'Available'),
('CR-202', 'Private', 2, 2, 'Occupied'),
('PR-301', 'General', 3, 3, 'Available'),
('SR-401', 'Operating Room', 4, 4, 'Maintenance'),
('IM-501', 'General', 5, 5, 'Occupied'),
('OR-601', 'General', 6, 6, 'Available'),
('RA-701', 'General', 7, 7, 'Occupied'),
('DE-801', 'Private', 10, 8, 'Available');
select * from  rooms ;

-- ============ 12 =====================
CREATE TABLE beds
(
id INT AUTO_INCREMENT PRIMARY KEY,
Room_id INT ,
Bed_Number VARCHAR(20) ,
Bed_Type ENUM('Standard','ICU','Emergency') NOT NULL,
Status ENUM('Available','Occupied','Maintenance') NOT NULL DEFAULT 'Available',
FOREIGN KEY (Room_id)
REFERENCES rooms(id)
ON UPDATE CASCADE
);
INSERT INTO beds
(Room_id, Bed_Number, Bed_Type, Status)
VALUES
(1, 'ER-B01', 'Emergency', 'Available'),
(1, 'ER-B02', 'Emergency', 'Occupied'),
(2, 'ER-B03', 'Emergency', 'Available'),
(3, 'CR-B01', 'Standard', 'Available'),
(3, 'CR-B02', 'Standard', 'Occupied'),
(4, 'CR-B03', 'Standard', 'Available'),
(5, 'PR-B01', 'Standard', 'Occupied'),
(6, 'SR-B01', 'Standard', 'Available'),
(7, 'IM-B01', 'Standard', 'Occupied'),
(8, 'OR-B01', 'Standard', 'Available'),
(9, 'RA-B01', 'ICU', 'Occupied'),
(10, 'DE-B01', 'Standard', 'Available'); 
select * from  beds ;
-- ========== 13 =============
CREATE TABLE admissions
(
id INT AUTO_INCREMENT PRIMARY KEY,
Patient_id INT ,
Bed_id INT ,
Admission_Date DATETIME ,
Discharge_Date DATETIME,
Admission_Reason VARCHAR(255),
Status ENUM('Admitted','Discharged') NOT NULL DEFAULT 'Admitted',
FOREIGN KEY (Patient_id)
REFERENCES patients(id)
ON UPDATE CASCADE,
FOREIGN KEY (Bed_id)
REFERENCES beds(id)
ON UPDATE CASCADE);
 select * from admissions ;
INSERT INTO admissions
(Patient_id, Bed_id, Admission_Date, Discharge_Date, Admission_Reason, Status)
VALUES
(1, 2, '2026-09-20 14:00:00', NULL, 'Chest Pain', 'Admitted'),
(2, 5, '2026-09-18 10:30:00', '2026-09-20 12:00:00', 'Routine Treatment', 'Discharged'),
(3, 11, '2026-09-21 16:00:00', NULL, 'Emergency Care', 'Admitted'),
(4, 7, '2026-09-15 09:00:00', '2026-09-18 15:00:00', 'Surgical Procedure', 'Discharged'),
(5, 9, '2026-09-19 11:00:00', NULL, 'Knee Injury', 'Admitted'),
(6, 2, '2026-09-20 08:30:00', '2026-09-21 13:00:00', 'Medical Observation', 'Discharged'),
(7, 6, '2026-09-21 12:00:00', NULL, 'Heart Examination', 'Admitted'),
(8, 4, '2026-09-17 14:30:00', '2026-09-19 10:00:00', 'General Checkup', 'Discharged'),
(9, 3, '2026-09-22 09:00:00', NULL, 'Emergency Treatment', 'Admitted'),
(10, 10, '2026-09-20 13:00:00', '2026-09-22 11:00:00', 'Dental Treatment', 'Discharged');
-- ================ 14 ==================
CREATE TABLE diagnoses
(
id INT AUTO_INCREMENT PRIMARY KEY,
Patient_id INT ,
Doctor_id INT ,
Diagnosis_Name VARCHAR(150) ,
Diagnosis_Date DATE ,
Description VARCHAR(255),
FOREIGN KEY (Patient_id)
REFERENCES patients(id)
ON UPDATE CASCADE,
FOREIGN KEY (Doctor_id)
REFERENCES doctors(Employee_id)
ON UPDATE CASCADE
);
 INSERT INTO diagnoses
(Patient_id, Doctor_id, Diagnosis_Name, Diagnosis_Date, Description)
VALUES
(1, 1, 'Hypertension', '2026-09-20', 'High blood pressure detected'),
(2, 7, 'Diabetes Type 2', '2026-09-18', 'Blood sugar level is elevated'),
(3, 11, 'Chest Pain', '2026-09-21', 'Patient reported chest discomfort'),
(4, 13, 'Gallstones', '2026-09-15', 'Gallstones detected during examination'),
(5, 17, 'Knee Injury', '2026-09-19', 'Knee injury requiring medical treatment'),
(6, 23, 'Common Cold', '2026-09-20', 'Mild cold symptoms'),
(7, 10, 'Lung Infection', '2026-09-21', 'Infection detected after examination'),
(8, 1, 'Heart Arrhythmia', '2026-09-17', 'Irregular heartbeat detected'),
(9, 7, 'Gastritis', '2026-09-22', 'Stomach inflammation detected'),
(10, 29, 'Dental Caries', '2026-09-20', 'Tooth decay detected');
select * from diagnoses ;
 
 -- ======= 15 ==========
 CREATE TABLE treatments
(
id INT AUTO_INCREMENT PRIMARY KEY,
Diagnosis_id INT ,
Treatment_Name VARCHAR(150) ,
Treatment_Date DATE,
Description VARCHAR(255),
Cost DECIMAL(10,2) ,
Status ENUM('Planned','In Progress','Completed') NOT NULL DEFAULT 'Planned',
FOREIGN KEY (Diagnosis_id)REFERENCES diagnoses(id)
ON UPDATE CASCADE
);
INSERT INTO treatments
(Diagnosis_id, Treatment_Name, Treatment_Date, Description, Cost, Status)
VALUES
(1, 'Blood Pressure Control', '2026-09-20', 'Medication and regular blood pressure monitoring', 300.00, 'In Progress'),
(2, 'Diabetes Management', '2026-09-18', 'Blood sugar monitoring and medication', 450.00, 'In Progress'),
(3, 'Cardiac Examination', '2026-09-21', 'ECG and cardiac monitoring', 600.00, 'Completed'),
(4, 'Gallstone Treatment', '2026-09-15', 'Medical treatment before surgery', 800.00, 'Planned'),
(5, 'Knee Physical Therapy', '2026-09-19', 'Physical therapy sessions for knee injury', 500.00, 'In Progress'),
(6, 'Cold Treatment', '2026-09-20', 'Medication and rest', 200.00, 'Completed'),
(7, 'Antibiotic Treatment', '2026-09-21', 'Antibiotics for lung infection', 350.00, 'In Progress'),
(8, 'Heart Rhythm Monitoring', '2026-09-17', 'Continuous monitoring of heart rhythm', 700.00, 'Completed'),
(9, 'Gastritis Treatment', '2026-09-22', 'Medication for stomach inflammation', 250.00, 'In Progress'),
(10, 'Dental Filling', '2026-09-20', 'Dental filling for tooth decay', 400.00, 'Completed');
select  * from  treatments ; 
 -- ================ Medicines and Prescriptions =============
-- =========== 16 =========
CREATE TABLE medicines
(
id INT AUTO_INCREMENT PRIMARY KEY,
Medicine_Name VARCHAR(150) NOT NULL,
Category_id INT ,
Manufacturer VARCHAR(150) ,
Unit_Price DECIMAL(10,2) ,
    Expiry_Date DATE ,
Prescription_Required varchar(100),
Status ENUM('Available','Out of Stock','Expired') NOT NULL DEFAULT 'Available',
FOREIGN KEY (Category_id)
REFERENCES medicine_categories(id)
ON UPDATE CASCADE
);
INSERT INTO medicines
(Medicine_Name,Category_id,Manufacturer,Unit_Price,Expiry_Date,Prescription_Required,Status)
VALUES
('Panadol',1,'GSK',50.00,'2028-05-01','No','Available'),
('Augmentin',2,'GSK',120.00,'2027-11-15','Yes','Available'),
('Brufen',3,'Abbott',75.00,'2028-03-20','No','Available'),
('Amoxicillin',2,'Eva Pharma',65.00,'2027-09-10','Yes','Available'),
('Cataflam',3,'Novartis',90.00,'2028-01-25','Yes','Available'),
('Omeprazole',4,'Pharco',55.00,'2029-02-18','No','Available'),
('Ventolin',5,'GSK',85.00,'2027-12-30','Yes','Available'),
('Vitamin C',1,'Eva Pharma',40.00,'2029-06-12','No','Available'),
('Metformin',6,'Mash Premiere',60.00,'2028-08-05','Yes','Available'),
('Flagyl',7,'Sanofi',45.00,'2027-10-22','Yes','Available');
-- ======== 17 ===========
CREATE TABLE medicine_categories
(
    id INT AUTO_INCREMENT PRIMARY KEY,
    Category_Name VARCHAR(100) ,
    Description VARCHAR(255) 
);
INSERT INTO medicine_categories
(Category_Name,Description)
VALUES
('Painkillers','Medicines used to relieve pain'),
('Antibiotics','Medicines used to treat bacterial infections'),
('Anti-inflammatory','Medicines used to reduce inflammation'),
('Gastrointestinal','Medicines used to treat stomach and digestive problems'),
('Respiratory','Medicines used to treat respiratory conditions'),
('Diabetes','Medicines used to control blood sugar'),
('Antimicrobial','Medicines used to treat infections');
-- ======== 18 =============
CREATE TABLE prescriptions
(
id INT AUTO_INCREMENT PRIMARY KEY,
Patient_id INT ,
Doctor_id INT ,
Prescription_Date DATE ,
Notes VARCHAR(255) ,
FOREIGN KEY (Patient_id) 
REFERENCES patients(id)
ON UPDATE CASCADE,
FOREIGN KEY (Doctor_id) 
REFERENCES doctors(Employee_id)
ON UPDATE CASCADE
);
INSERT INTO prescriptions
(Patient_id,Doctor_id,Prescription_Date,Notes)
VALUES
(1,1,'2026-09-21','Pain relief and fever treatment'),
(2,7,'2026-09-21','Antibiotic treatment'),
(3,11,'2026-09-21','Treatment for respiratory infection'),
(4,13,'2026-09-20','Post-surgery medication'),
(5,17,'2026-09-20','Treatment for knee inflammation'),
(6,23,'2026-09-21','Pediatric medication'),
(7,1,'2026-09-22','Heart-related medication'),
(8,10,'2026-09-22','Radiology follow-up medication'),
(9,7,'2026-09-22','Digestive system treatment'),
(10,29,'2026-09-22','Dental treatment medication');
-- ======= 19 =============
CREATE TABLE prescription_details
(
id INT AUTO_INCREMENT PRIMARY KEY,
Prescription_id INT,
Medicine_id INT ,
Dosage VARCHAR(100) ,
Frequency VARCHAR(100) ,
Duration VARCHAR(50) ,
Quantity INT NOT NULL,
FOREIGN KEY (Prescription_id)
REFERENCES prescriptions(id)
ON UPDATE CASCADE ,
FOREIGN KEY (Medicine_id) 
REFERENCES medicines(id)
ON UPDATE CASCADE
);
INSERT INTO prescription_details
(Prescription_id,Medicine_id,Dosage,Frequency,Duration,Quantity)
VALUES
(1,1,'500 mg','Every 8 hours','5 days',15),
(1,3,'400 mg','Every 12 hours','5 days',10),
(2,2,'625 mg','Every 8 hours','7 days',21),
(3,7,'2 puffs','Twice daily','10 days',1),
(4,5,'50 mg','Once daily','10 days',10),
(5,3,'400 mg','Every 12 hours','7 days',14),
(6,8,'500 mg','Once daily','30 days',30),
(7,9,'500 mg','Twice daily','30 days',60),
(8,1,'500 mg','Every 8 hours','3 days',9),
(9,6,'20 mg','Once daily','14 days',14),
(10,4,'500 mg','Every 8 hours','5 days',15);
-- ======== 20 =========
CREATE TABLE medicine_stock
(
id INT AUTO_INCREMENT PRIMARY KEY,
Medicine_id INT ,
Quantity INT,
Minimum_Quantity INT ,
Storage_Location VARCHAR(100) ,
Last_Updated DATE ,
FOREIGN KEY (Medicine_id) 
REFERENCES medicines(id)
ON UPDATE CASCADE
);
INSERT INTO medicine_stock
(Medicine_id,Quantity,Minimum_Quantity,Storage_Location,Last_Updated)
VALUES
(1,150,30,'Pharmacy A','2026-09-22'),
(2,80,20,'Pharmacy A','2026-09-22'),
(3,120,25,'Pharmacy B','2026-09-21'),
(4,90,20,'Pharmacy B','2026-09-22'),
(5,60,15,'Pharmacy A','2026-09-21'),
(6,100,20,'Pharmacy C','2026-09-22'),
(7,45,10,'Pharmacy C','2026-09-20'),
(8,200,40,'Pharmacy A','2026-09-22'),
(9,75,15,'Pharmacy B','2026-09-21'),
(10,55,10,'Pharmacy C','2026-09-22'); 

#8#

CREATE TABLE lab_tests
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Test_Name VARCHAR(150) NOT NULL,
    Test_Type VARCHAR(100),
    Description VARCHAR(255),
    Cost DECIMAL(10,2),
    Preparation_Required VARCHAR(255),
    Status ENUM('Available','Unavailable') NOT NULL DEFAULT 'Available'
);

INSERT INTO lab_tests
(Test_Name, Test_Type, Description, Cost, Preparation_Required, Status)
VALUES
('Complete Blood Count','Blood Test','Measures blood cells and hemoglobin',150.00,'No special preparation','Available'),
('Blood Sugar','Blood Test','Measures blood glucose level',80.00,'Fasting for 8 hours','Available'),
('Liver Function Test','Blood Test','Checks liver function',250.00,'Fasting for 8 hours','Available'),
('Kidney Function Test','Blood Test','Checks kidney function',220.00,'Fasting for 8 hours','Available'),
('Cholesterol Test','Blood Test','Measures cholesterol levels',180.00,'Fasting for 8 hours','Available'),
('Urine Analysis','Urine Test','General urine examination',100.00,'Clean urine sample','Available'),
('Thyroid Function Test','Blood Test','Measures thyroid hormones',300.00,'No special preparation','Available'),
('Vitamin D Test','Blood Test','Measures vitamin D level',350.00,'No special preparation','Available'),
('CRP Test','Blood Test','Detects inflammation',150.00,'No special preparation','Available'),
('HbA1c Test','Blood Test','Measures average blood sugar',200.00,'No fasting required','Available');

select * from lab_tests ; 

CREATE TABLE lab_order
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Patient_id INT,
    Doctor_id INT,
    Test_id INT,
    Order_Date DATE,
    Status ENUM('Pending','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
    Notes VARCHAR(255),

    FOREIGN KEY (Patient_id) REFERENCES patients(id)
    ON UPDATE CASCADE,

    FOREIGN KEY (Doctor_id) REFERENCES doctors(Employee_id)
    ON UPDATE CASCADE,

    FOREIGN KEY (Test_id) REFERENCES lab_tests(id)
    ON UPDATE CASCADE
);

INSERT INTO lab_order
(Patient_id, Doctor_id, Test_id, Order_Date, Status, Notes)
VALUES
(1,1,1,'2026-09-21','Completed','Routine blood examination'),
(2,7,2,'2026-09-21','Completed','Diabetes monitoring'),
(3,11,3,'2026-09-21','Pending','Liver function check'),
(4,13,4,'2026-09-20','Completed','Kidney function evaluation'),
(5,17,5,'2026-09-20','Pending','Cholesterol check'),
(6,23,6,'2026-09-21','Completed','Urine examination'),
(7,1,7,'2026-09-22','Pending','Thyroid examination'),
(8,10,8,'2026-09-22','Completed','Vitamin D check'),
(9,7,9,'2026-09-22','Completed','Inflammation check'),
(10,29,10,'2026-09-22','Pending','Diabetes follow-up');

select * from lab_order ; 


CREATE TABLE lab_results
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Lab_Order_id INT,
    Result_Value VARCHAR(255),
    Normal_Range VARCHAR(100),
    Result_Date DATE,
    Notes VARCHAR(255),

    FOREIGN KEY (Lab_Order_id) REFERENCES lab_orders(id)
    ON UPDATE CASCADE
);

INSERT INTO lab_results
(Lab_Order_id, Result_Value, Normal_Range, Result_Date, Notes)
VALUES
(1,'13.5 g/dL','12-16 g/dL','2026-09-21','Normal'),
(2,'125 mg/dL','70-100 mg/dL','2026-09-21','Above normal'),
(3,'45 U/L','10-40 U/L','2026-09-22','Slightly elevated'),
(4,'1.0 mg/dL','0.6-1.3 mg/dL','2026-09-20','Normal'),
(5,'190 mg/dL','125-200 mg/dL','2026-09-21','Normal'),
(6,'Normal','Normal','2026-09-21','No infection detected'),
(7,'3.2 mIU/L','0.4-4.0 mIU/L','2026-09-22','Normal'),
(8,'22 ng/mL','30-100 ng/mL','2026-09-22','Low'),
(9,'8 mg/L','0-5 mg/L','2026-09-22','Elevated'),
(10,'7.2%','Below 5.7%','2026-09-23','Above normal');

select * from  lab_results ; 

CREATE TABLE radiology_services
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Service_Name VARCHAR(150) NOT NULL,
    Service_Type VARCHAR(100),
    Description VARCHAR(255),
    Cost DECIMAL(10,2),
    Status ENUM('Available','Unavailable') NOT NULL DEFAULT 'Available'
);

INSERT INTO radiology_services
(Service_Name, Service_Type, Description, Cost, Status)
VALUES
('Chest X-Ray','X-Ray','Chest radiography',300.00,'Available'),
('Abdominal X-Ray','X-Ray','Abdominal radiography',350.00,'Available'),
('CT Brain','CT Scan','Computed tomography of brain',1200.00,'Available'),
('CT Chest','CT Scan','Computed tomography of chest',1500.00,'Available'),
('MRI Brain','MRI','Magnetic resonance imaging of brain',2500.00,'Available'),
('MRI Knee','MRI','Magnetic resonance imaging of knee',2200.00,'Available'),
('Abdominal Ultrasound','Ultrasound','Ultrasound examination of abdomen',500.00,'Available'),
('Pelvic Ultrasound','Ultrasound','Ultrasound examination of pelvis',450.00,'Available'),
('Echocardiography','Ultrasound','Ultrasound examination of heart',800.00,'Available'),
('Dental X-Ray','X-Ray','Dental radiography',250.00,'Available');

 select * from radiology_services;

CREATE TABLE radiology_orders
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Patient_id INT,
    Doctor_id INT,
    Service_id INT,
    Order_Date DATE,
    Status ENUM('Pending','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
    Notes VARCHAR(255),

    FOREIGN KEY (Patient_id) REFERENCES patients(id)
    ON UPDATE CASCADE,

    FOREIGN KEY (Doctor_id) REFERENCES doctors(Employee_id)
    ON UPDATE CASCADE,

    FOREIGN KEY (Service_id) REFERENCES radiology_services(id)
    ON UPDATE CASCADE
);

INSERT INTO radiology_orders
(Patient_id, Doctor_id, Service_id, Order_Date, Status, Notes)
VALUES
(1,1,1,'2026-09-21','Completed','Chest examination'),
(2,7,2,'2026-09-21','Completed','Abdominal examination'),
(3,11,3,'2026-09-21','Pending','Brain examination'),
(4,13,4,'2026-09-20','Completed','Chest CT'),
(5,17,6,'2026-09-20','Pending','Knee examination'),
(6,23,7,'2026-09-21','Completed','Abdominal ultrasound'),
(7,1,9,'2026-09-22','Pending','Heart examination'),
(8,10,5,'2026-09-22','Completed','Brain MRI'),
(9,7,8,'2026-09-22','Completed','Pelvic examination'),
(10,29,10,'2026-09-22','Pending','Dental examination');

select * from radiology_orders;

CREATE TABLE invoices
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Patient_id INT,
    Invoice_Date DATE,
    Total_Amount DECIMAL(10,2),
    Paid_Amount DECIMAL(10,2),
    Remaining_Amount DECIMAL(10,2),
    Status ENUM('Paid','Partially Paid','Unpaid') NOT NULL DEFAULT 'Unpaid',

    FOREIGN KEY (Patient_id) REFERENCES patients(id)
    ON UPDATE CASCADE
);

INSERT INTO invoices
(Patient_id, Invoice_Date, Total_Amount, Paid_Amount, Remaining_Amount, Status)
VALUES
(1,'2026-09-21',500.00,500.00,0.00,'Paid'),
(2,'2026-09-21',800.00,500.00,300.00,'Partially Paid'),
(3,'2026-09-21',1200.00,0.00,1200.00,'Unpaid'),
(4,'2026-09-20',1500.00,1500.00,0.00,'Paid'),
(5,'2026-09-20',900.00,400.00,500.00,'Partially Paid'),
(6,'2026-09-21',350.00,350.00,0.00,'Paid'),
(7,'2026-09-22',800.00,0.00,800.00,'Unpaid'),
(8,'2026-09-22',2500.00,1500.00,1000.00,'Partially Paid'),
(9,'2026-09-22',600.00,600.00,0.00,'Paid'),
(10,'2026-09-22',450.00,0.00,450.00,'Unpaid');

select * from invoices;

CREATE TABLE payment
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Invoice_id INT,
    Payment_Date DATE,
    Amount DECIMAL(10,2),
    Payment_Method ENUM('Cash','Credit Card','Debit Card','Bank Transfer'),
    Reference_Number VARCHAR(100),
    Notes VARCHAR(255),

    FOREIGN KEY (Invoice_id) REFERENCES invoices(id)
    ON UPDATE CASCADE
);

INSERT INTO payment

(Invoice_id, Payment_Date, Amount, Payment_Method, Reference_Number, Notes)
VALUES
(1,'2026-09-21',500.00,'Cash','PAY001','Full payment'),
(2,'2026-09-21',500.00,'Credit Card','PAY002','Partial payment'),
(4,'2026-09-20',1500.00,'Bank Transfer','PAY003','Full payment'),
(5,'2026-09-20',400.00,'Cash','PAY004','Partial payment'),
(6,'2026-09-21',350.00,'Debit Card','PAY005','Full payment'),
(8,'2026-09-22',1500.00,'Credit Card','PAY006','Partial payment'),
(9,'2026-09-22',600.00,'Cash','PAY007','Full payment'),
(2,'2026-09-22',300.00,'Cash','PAY008','Additional payment'),
(5,'2026-09-22',100.00,'Cash','PAY009','Additional payment'),
(8,'2026-09-23',500.00,'Bank Transfer','PAY010','Additional payment');

select * from payment;


CREATE TABLE roles
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Role_Name VARCHAR(100) NOT NULL UNIQUE,
    Description VARCHAR(255)
);

INSERT INTO roles
(Role_Name, Description)
VALUES
('Administrator','Full system access'),
('Doctor','Doctor system access'),
('Nurse','Nurse system access'),
('Receptionist','Patient and appointment management'),
('Pharmacist','Medicine and prescription management');

select * from roles;

CREATE TABLE users
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    Employee_id INT UNIQUE,
    Role_id INT,
    Username VARCHAR(100) NOT NULL UNIQUE,
    Password_Hash VARCHAR(255) NOT NULL,
    Status ENUM('Active','Inactive') NOT NULL DEFAULT 'Active',
    Created_At DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (Employee_id)
    REFERENCES employees(id)
    ON UPDATE CASCADE,

    FOREIGN KEY (Role_id) REFERENCES roles(id)
    ON UPDATE CASCADE
);

INSERT INTO users
(Employee_id, Role_id, Username, Password_Hash, Status)
VALUES
(1,1,'admin_user','HASH_ADMIN_001','Active'),
(7,2,'doctor_user1','HASH_DOCTOR_001','Active'),
(10,2,'doctor_user2','HASH_DOCTOR_002','Active'),
(2,3,'nurse_user1','HASH_NURSE_001','Active'),
(6,3,'nurse_user2','HASH_NURSE_002','Active'),
(5,4,'reception_user1','HASH_RECEP_001','Active'),
(9,4,'reception_user2','HASH_RECEP_002','Active'),
(16,5,'pharmacist_user1','HASH_PHARM_001','Active'),
(18,5,'pharmacist_user2','HASH_PHARM_002','Active'),
(23,2,'doctor_user3','HASH_DOCTOR_003','Active');

select * from users;

CREATE TABLE audit_logs
(
    id INT AUTO_INCREMENT PRIMARY KEY auto_increment,
    User_id INT,
    Action_Type VARCHAR(100),
    Table_Name VARCHAR(100),
    Record_id INT,
    Action_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Description VARCHAR(255),

    FOREIGN KEY (User_id) REFERENCES users(id)
    ON UPDATE CASCADE
);

INSERT INTO audit_logs
(User_id, Action_Type, Table_Name, Record_id, Description)
VALUES
(1,'INSERT','patients',1,'New patient added'),
(2,'UPDATE','medical_records',1,'Medical record updated'),
(3,'INSERT','lab_orders',2,'New laboratory order created'),
(4,'UPDATE','appointments',3,'Appointment status updated'),
(5,'INSERT','prescriptions',2,'New prescription created'),
(6,'UPDATE','patients',5,'Patient information updated'),
(7,'INSERT','invoices',4,'New invoice created'),
(8,'INSERT','payments',1,'Payment recorded'),
(9,'UPDATE','medicine_stock',3,'Medicine stock updated'),
(10,'INSERT','radiology_orders',5,'New radiology order created');

select * from audit_logs;


select * 
from payment
where Amount = 300 ;


select * 
from payment
where Amount =300 or Payment_Method = 'Card' ;

select * 
from payment
where Amount =1500 and Payment_Method = 'Credit Card' ;


SELECT Test_Name, Cost
FROM lab_tests
WHERE Cost > (
    SELECT AVG(Cost)
    FROM lab_tests
);


SELECT id, Patient_id, Total_Amount
FROM invoices
WHERE Total_Amount > (
    SELECT AVG(Total_Amount)
    FROM invoices
);

SELECT * FROM (
SELECT id,Patient_id,Total_Amount,
ROW_NUMBER() OVER (ORDER BY Total_Amount DESC) AS Row_Num
FROM invoices
) AS ranked_invoices
WHERE Row_Num <= 5;


CREATE VIEW high_payments AS
SELECT 
    id AS Payment_ID, Invoice_id, Amount, Payment_Date, Payment_Method
FROM payments
WHERE Amount > 500;

SELECT *
FROM high_payments;


DELIMITER //

CREATE PROCEDURE get_high_payments(IN min_amount DECIMAL(10,2))
BEGIN
    SELECT 
id AS Payment_ID,Invoice_id,Amount,Payment_Date,Payment_Method
FROM payments
WHERE Amount > min_amount;
END //

DELIMITER ;

CALL get_high_payments(500);


DELIMITER //

CREATE TRIGGER check_employee_status
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    IF NEW.Status IS NULL THEN
        SET NEW.Status = 'Active';
    END IF;
END //

DELIMITER ;


DELIMITER //

CREATE TRIGGER payment_update_log
AFTER UPDATE ON payments
FOR EACH ROW
BEGIN
    INSERT INTO audit_logs
    (User_id, Action_Type, Table_Name, Record_id, Action_Date, Description)
    VALUES
    (1, 'UPDATE', 'payments', NEW.id, NOW(),
     'Payment record was updated');
END //

DELIMITER ;
 
 
start TRANSACTION;
UPDATE payment
SET Amount = Amount + 500
WHERE id = 2;

rollback;


START TRANSACTION;
UPDATE invoices
SET Total_Amount = Total_Amount - 500
WHERE id = 1 ;

COMMIT;


CREATE USER 'omar'@'localhost'
IDENTIFIED BY '123456';

GRANT SELECT
ON hospital.payment
TO 'omar'@'localhost';







































































































































