CREATE DATABASE IF NOT EXISTS WebSysSiaIm;
USE WebSysSiaIm;

DROP TABLES IF EXISTS Staff;
DROP TABLES IF EXISTS Services;
DROP TABLES IF EXISTS Patient;
DROP TABLES IF EXISTS Doctor;
DROP TABLES IF EXISTS Appointments;
DROP TABLES IF EXISTS patientHistory;
DROP TABLES IF EXISTS Products;
DROP TABLES IF EXISTS Orders;
DROP TABLES IF EXISTS Order_items;
DROP TABLES IF EXISTS Payment;

CREATE TABLE Staff(
	staff_id INT PRIMARY KEY,
    staff_name VARCHAR(50),
    contact_number VARCHAR(11),
    email VARCHAR(50),
    passw VARCHAR(50),
    role VARCHAR(50)
    );
    
CREATE TABLE Services(
	service_id INT PRIMARY KEY,
    service_type VARCHAR(50),
    service_fee DECIMAL(10, 2),
    service_description VARCHAR(50)
    );
    
CREATE TABLE Patient(
	patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    patient_type VARCHAR(50),
    patient_age INT,
    patient_bod VARCHAR(20),
    owners_name VARCHAR(50),
    patient_history VARCHAR(100)
    );
    
CREATE TABLE Doctor(
	doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50),
    email VARCHAR(50),
    contact_num VARCHAR(11),
    specialization VARCHAR(50),
    work_hours VARCHAR(50)
    );
    
CREATE TABLE Appointments(
	appoint_id INT PRIMARY KEY,
    appoint_sched VARCHAR(50),
    doctor_id INT,
    patient_id INT,
    service_id INT,
    appoint_status VARCHAR(50)
    );
    
CREATE TABLE patientHistory(
	history_id INT PRIMARY KEY,
    patient_id INT,
    service_id INT,
    doctor_id INT,
    appointment_id INT,
    diagnosis VARCHAR(50),
    treatment VARCHAR(50),
    history_date VARCHAR(50)
    );
    
CREATE TABLE Products(
	product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(50),
    product_price DECIMAL(10, 2)
    );
    
CREATE TABLE Orders(
	order_id INT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10, 2),
    order_status VARCHAR(50)
    );
    
CREATE TABLE Order_items(
	order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    service_id INT,
    quantity INT,
    subtotal DECIMAL(10, 2)
    );
    
CREATE TABLE Payment(
	payment_id INT PRIMARY KEY,
    payment_type VARCHAR(50),
    service_id INT,
    payment_amount DECIMAL(10, 2),
    payment_status VARCHAR(50),
    payment_date VARCHAR(50)
    );
    
INSERT INTO Staff (staff_id, staff_name, contact_number, email, passw, role) VALUES
	(1, "Marron Juri Banaglorioso", "096969", "marunjuri", "12345", "Receptionist");
    
INSERT INTO Services (service_id, service_type, service_fee, service_description) VALUES
	(1, "Check-up", 500, "General check-up"),
    (2, "Vaccination", 800, "Core and non-core vaccines"),
    (3, "Deworming and Anti-parasite Treatment", 1200, "Safe deworming and treatments for external pests"),
    (4, "Spay and Neuter", 3500, "Routine sterelization pocedures"),
    (5, "Imaging", 850, "X-ray, ultrasound, and echocardiogram");
    
INSERT INTO Doctor (doctor_id, doctor_name, email, contact_num, specialization, work_hours) VALUES
	(1, "Victor Cairel", "victor@gmail.com", "099999", "Anesthesiology", "Monday and Tuesday"),
    (2, "Xander Rusia", "xander@gmail.com", "099956644", "Cardiology", "Wednesday and Thursday"),
    (3, "Gabby Clavecillas", "gabby@gmail.com", "09785461", "Radiology", "Friday and Saturday");
    
INSERT INTO Products (product_name, product_price) VALUES
	("Pet Shampoo", 550),
    ("Pet Soap", 160),
    ("Dog Food", 1500),
    ("Cat Food", 1200);
    
SELECT * FROM Staff;