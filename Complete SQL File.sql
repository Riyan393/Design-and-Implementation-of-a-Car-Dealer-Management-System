-- Create Database
CREATE DATABASE CarDealerDB;
USE CarDealerDB;

-- Table Creation Scripts
-- Table: CARS
CREATE TABLE CARS (
    CarID INT AUTO_INCREMENT PRIMARY KEY,
    Make VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    Year INT NOT NULL,
    Colour VARCHAR(30),
    Mileage INT CHECK (Mileage >= 0),
    FuelType ENUM('Petrol', 'Diesel', 'Hybrid', 'Electric') NOT NULL,
    Transmission ENUM('Manual', 'Automatic') NOT NULL,
    Price DECIMAL(10,2) CHECK (Price >= 0),
    Status ENUM('Available', 'Sold') NOT NULL DEFAULT 'Available',
    PurchaseDate DATE NOT NULL,
    CHECK (Year >= 1980)
);

-- Table: CUSTOMERS
CREATE TABLE CUSTOMERS (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Address VARCHAR(200) NOT NULL,
    City VARCHAR(100) NOT NULL,
    Postcode VARCHAR(10) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100) NOT NULL
);

-- Table: STAFF
CREATE TABLE STAFF (
    StaffID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    JobTitle VARCHAR(50) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100) NOT NULL
);

-- Table: SALES
CREATE TABLE SALES (
    SaleID INT AUTO_INCREMENT PRIMARY KEY,
    CarID INT NOT NULL UNIQUE,
    CustomerID INT NOT NULL,
    StaffID INT NULL,
    SaleDate DATE NOT NULL,
    SalePrice DECIMAL(10,2) CHECK (SalePrice >= 0),
    PaymentMethod ENUM('Cash', 'Card', 'Finance') NOT NULL,

    CONSTRAINT fk_sales_car 
        FOREIGN KEY (CarID) REFERENCES CARS(CarID)
        ON UPDATE CASCADE ON DELETE RESTRICT,

    CONSTRAINT fk_sales_customer
        FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID)
        ON UPDATE CASCADE ON DELETE RESTRICT,

    CONSTRAINT fk_sales_staff
        FOREIGN KEY (StaffID) REFERENCES STAFF(StaffID)
        ON UPDATE CASCADE ON DELETE SET NULL
);


-- Table: SERVICES
CREATE TABLE SERVICES (
    ServiceID INT AUTO_INCREMENT PRIMARY KEY,
    CarID INT NOT NULL,
    StaffID INT NULL,
    ServiceDate DATE NOT NULL,
    ServiceType VARCHAR(100) NOT NULL,
    ServiceCost DECIMAL(10,2) CHECK (ServiceCost >= 0),
    Notes VARCHAR(500),

    CONSTRAINT fk_services_car
        FOREIGN KEY (CarID) REFERENCES CARS(CarID)
        ON UPDATE CASCADE ON DELETE CASCADE,

    CONSTRAINT fk_services_staff
        FOREIGN KEY (StaffID) REFERENCES STAFF(StaffID)
        ON UPDATE CASCADE ON DELETE SET NULL
);


-- Task 4: Populate the Tables
-- 1. STAFF
INSERT INTO STAFF (FirstName, LastName, JobTitle, Phone, Email) VALUES
('Muhammad', 'Qasim', 'Sales Executive', '03001234501', 'mqasim@drivesmart.pk'),
('Naveed', 'Ashraf', 'Sales Manager', '03001234502', 'nashraf@drivesmart.pk'),
('Saad', 'Umar', 'Mechanic', '03001234503', 'saad.umar@drivesmart.pk'),
('Muhammad', 'Aurang Zaib', 'Senior Mechanic', '03001234504', 'aurang.zaib@drivesmart.pk'),
('Muhammad', 'Fahad Saeed', 'Customer Service Officer', '03001234505', 'fahad.saeed@drivesmart.pk'),
('Adeel', 'Khan', 'Sales Executive', '03001234506', 'adeel.khan@drivesmart.pk'),
('Imran', 'Malik', 'Mechanic', '03001234507', 'imran.malik@drivesmart.pk'),
('Usman', 'Sheikh', 'Sales Advisor', '03001234508', 'usman.sheikh@drivesmart.pk'),
('Bilal', 'Rafiq', 'Mechanic', '03001234509', 'bilal.rafiq@drivesmart.pk'),
('Khurram', 'Shahzad', 'Sales Advisor', '03001234510', 'khurram.shahzad@drivesmart.pk'),
('Hassan', 'Javed', 'Technician', '03001234511', 'hassan.javed@drivesmart.pk'),
('Ahsan', 'Iqbal', 'Sales Consultant', '03001234512', 'ahsan.iqbal@drivesmart.pk'),
('Sami', 'Mehmood', 'Mechanic', '03001234513', 'sami.mehmood@drivesmart.pk'),
('Shahid', 'Munir', 'Workshop Supervisor', '03001234514', 'shahid.munir@drivesmart.pk'),
('Junaid', 'Akhtar', 'Sales Executive', '03001234515', 'junaid.akhtar@drivesmart.pk');

-- 2. CUSTOMERS
INSERT INTO CUSTOMERS (FirstName, LastName, Address, City, Postcode, Phone, Email) VALUES
('Ahmed', 'Raza', 'Street 12, Model Town', 'Lahore', '54000', '03110000001', 'ahmed.raza@gmail.com'),
('Sana', 'Khalid', 'House 22, F-10', 'Islamabad', '44000', '03110000002', 'sana.khalid@gmail.com'),
('Hamza', 'Butt', 'Gulshan Block 3', 'Karachi', '75500', '03110000003', 'hamza.butt@yahoo.com'),
('Ayesha', 'Nadeem', 'Street 5, Bahria Town', 'Lahore', '53720', '03110000004', 'ayesha.nadeem@gmail.com'),
('Talha', 'Shah', 'G-9/1', 'Islamabad', '44000', '03110000005', 'talha.shah@gmail.com'),
('Zain', 'Ali', 'Saddar Cantt', 'Rawalpindi', '46000', '03110000006', 'zain.ali@gmail.com'),
('Hira', 'Zafar', 'Clifton Block 5', 'Karachi', '75600', '03110000007', 'hira.zafar@gmail.com'),
('Osama', 'Khan', 'Wapda Town Phase 1', 'Lahore', '54770', '03110000008', 'osama.khan@gmail.com'),
('Fatima', 'Babar', 'Bahria Phase 4', 'Rawalpindi', '46220', '03110000009', 'fatima.babar@gmail.com'),
('Ali', 'Jafari', 'Street 4, Johar Town', 'Lahore', '54782', '03110000010', 'ali.jafari@gmail.com'),
('Raheel', 'Siddiqui', 'DHA Phase 6', 'Karachi', '75550', '03110000011', 'raheel.siddiqui@gmail.com'),
('Mehwish', 'Sultan', 'F-11/3', 'Islamabad', '44000', '03110000012', 'mehwish.sultan@gmail.com'),
('Shahzaib', 'Khan', 'Cantt Area', 'Peshawar', '25000', '03110000013', 'shahzaib.khan@gmail.com'),
('Hassan', 'Farooq', 'Quetta Cantt', 'Quetta', '87300', '03110000014', 'hassan.farooq@gmail.com'),
('Zoya', 'Saleem', 'Bahria Town', 'Karachi', '75260', '03110000015', 'zoya.saleem@gmail.com');

-- 3. CARS
INSERT INTO CARS (Make, Model, Year, Colour, Mileage, FuelType, Transmission, Price, Status, PurchaseDate) VALUES
('Toyota', 'Corolla GLi', 2018, 'White', 45000, 'Petrol', 'Manual', 2450000, 'Available', '2023-01-12'),
('Honda', 'Civic Oriel', 2020, 'Black', 30000, 'Petrol', 'Automatic', 4850000, 'Sold', '2023-02-15'),
('Suzuki', 'Cultus VXL', 2019, 'Silver', 38000, 'Petrol', 'Manual', 1850000, 'Available', '2023-03-18'),
('Toyota', 'Yaris ATIV', 2021, 'Blue', 15000, 'Petrol', 'Automatic', 3150000, 'Available', '2023-04-20'),
('Honda', 'City Aspire', 2017, 'White', 52000, 'Petrol', 'Manual', 2250000, 'Sold', '2023-02-10'),
('Suzuki', 'Alto VXR', 2022, 'Red', 8000, 'Petrol', 'Manual', 1750000, 'Available', '2023-05-12'),
('Kia', 'Sportage AWD', 2021, 'Grey', 20000, 'Petrol', 'Automatic', 6200000, 'Available', '2023-05-18'),
('Hyundai', 'Tucson GLS', 2022, 'White', 12000, 'Petrol', 'Automatic', 6800000, 'Sold', '2023-03-22'),
('Toyota', 'Prado TX', 2015, 'Black', 85000, 'Diesel', 'Automatic', 13800000, 'Available', '2023-06-02'),
('Honda', 'Vezel Hybrid', 2018, 'Silver', 40000, 'Hybrid', 'Automatic', 5200000, 'Available', '2023-06-20'),
('Suzuki', 'Wagon R VXL', 2020, 'Blue', 25000, 'Petrol', 'Manual', 1900000, 'Available', '2023-05-01'),
('Toyota', 'Aqua Hybrid', 2019, 'White', 30000, 'Hybrid', 'Automatic', 3550000, 'Sold', '2023-02-28'),
('Honda', 'BR-V', 2019, 'Brown', 36000, 'Petrol', 'Automatic', 3750000, 'Available', '2023-03-12'),
('Kia', 'Picanto AT', 2021, 'Yellow', 17000, 'Petrol', 'Automatic', 2100000, 'Available', '2023-05-10'),
('Toyota', 'Fortuner Sigma 4', 2020, 'Black', 22000, 'Diesel', 'Automatic', 11200000, 'Available', '2023-04-15');

-- 4. SALES
INSERT INTO SALES (CarID, CustomerID, StaffID, SaleDate, SalePrice, PaymentMethod) VALUES
(2, 1, 1, '2023-06-10', 4800000, 'Card'),
(5, 3, 2, '2023-06-15', 2200000, 'Cash'),
(8, 6, 4, '2023-06-20', 6700000, 'Finance'),
(12, 2, 5, '2023-06-25', 3500000, 'Card'),

-- Additional sales for testing
(1, 4, 10, '2023-07-11', 2400000, 'Cash'),
(3, 8, 11, '2023-07-12', 1800000, 'Card'),
(6, 9, 3, '2023-07-13', 1700000, 'Cash'),
(7, 10, 6, '2023-07-14', 6100000, 'Finance'),
(9, 11, 8, '2023-07-15', 13500000, 'Card'),
(10, 14, 9, '2023-07-16', 5100000, 'Cash'),
(11, 12, 7, '2023-07-17', 1850000, 'Card'),
(13, 13, 15, '2023-07-18', 3650000, 'Finance');

-- 5. SERVICES
INSERT INTO SERVICES (CarID, StaffID, ServiceDate, ServiceType, ServiceCost, Notes) VALUES
(1, 3, '2023-07-01', 'Oil Change', 6000, 'Routine maintenance'),
(2, 4, '2023-07-02', 'Engine Tuning', 15000, 'Performance tuning before delivery'),
(3, 7, '2023-07-03', 'Brake Service', 8000, 'Front brake pads replaced'),
(4, 9, '2023-07-04', 'AC Service', 5000, 'Cooling reduced'),
(5, 3, '2023-07-05', 'General Inspection', 3000, 'Pre-sale check'),
(6, 7, '2023-07-06', 'Wheel Alignment', 2500, 'Steering vibration issue'),
(7, 4, '2023-07-07', 'Oil Change', 6000, 'Routine service'),
(8, 9, '2023-07-08', 'Suspension Repair', 12000, 'Rear shocks replaced'),
(9, 3, '2023-07-09', 'Engine Overhaul', 35000, 'Major service'),
(10, 7, '2023-07-10', 'Battery Replacement', 9000, 'Hybrid battery check'),
(11, 4, '2023-07-11', 'Tyre Replacement', 22000, 'All four tyres replaced'),
(12, 9, '2023-07-12', 'Hybrid Maintenance', 18000, 'ECU software update'),
(13, 3, '2023-07-13', 'Detailing', 4000, 'Interior + exterior detailing'),
(14, 7, '2023-07-14', 'Oil Change', 6000, 'Routine check'),
(15, 4, '2023-07-15', 'Brake Replacement', 15000, 'Rear brake pads replaced');





-- Query 1: List All Cars Available for Sale
SELECT CarID, Make, Model, Year, Colour, Price 
FROM CARS
WHERE Status = 'Available';


-- Query 2: List All Cars That Have Been Sold
SELECT s.SaleID, c.Make, c.Model, s.SaleDate, s.SalePrice
FROM SALES s
JOIN CARS c ON s.CarID = c.CarID
ORDER BY s.SaleDate DESC;


-- Query 3: Total Sales Revenue Generated
SELECT SUM(SalePrice) AS Total_Revenue
FROM SALES;


-- Query 4: Sales Made by a Specific Staff Member (e.g., Muhammad Qasim – StaffID 1)
SELECT s.SaleID, c.FirstName AS Customer, ca.Make, ca.Model, s.SalePrice, s.SaleDate
FROM SALES s
JOIN CUSTOMERS c ON s.CustomerID = c.CustomerID
JOIN CARS ca ON s.CarID = ca.CarID
WHERE s.StaffID = 1;


-- Query 5: Cars With Past Service Records
SELECT sv.ServiceID, ca.Make, ca.Model, sv.ServiceDate, sv.ServiceType, sv.ServiceCost
FROM SERVICES sv
JOIN CARS ca ON sv.CarID = ca.CarID
WHERE sv.ServiceDate < CURDATE()
ORDER BY sv.ServiceDate DESC;


-- Query 6: Cars With Services After Being Sold
SELECT ca.CarID, ca.Make, ca.Model, s.ServiceDate, s.ServiceType
FROM SERVICES s
JOIN CARS ca ON s.CarID = ca.CarID
JOIN SALES sl ON sl.CarID = ca.CarID
WHERE s.ServiceDate > sl.SaleDate;


-- Query 7: Customer Purchase History
SELECT cu.CustomerID, cu.FirstName, cu.LastName, ca.Make, ca.Model, sl.SaleDate, sl.SalePrice
FROM CUSTOMERS cu
JOIN SALES sl ON cu.CustomerID = sl.CustomerID
JOIN CARS ca ON ca.CarID = sl.CarID
ORDER BY cu.CustomerID, sl.SaleDate;


-- Query 8: Count of Cars Sold by Each Staff Member
SELECT st.StaffID, st.FirstName, st.LastName, COUNT(s.SaleID) AS TotalCarsSold
FROM STAFF st
LEFT JOIN SALES s ON st.StaffID = s.StaffID
GROUP BY st.StaffID, st.FirstName, st.LastName
ORDER BY TotalCarsSold DESC;


-- Query 9: Cars Due for Service Before a Given Date
SELECT c.CarID, c.Make, c.Model, MAX(s.ServiceDate) AS LastServiceDate
FROM CARS c
JOIN SERVICES s ON c.CarID = s.CarID
GROUP BY c.CarID, c.Make, c.Model
HAVING MAX(s.ServiceDate) < DATE_SUB(CURDATE(), INTERVAL -30 DAY);


-- Query 10: Most Frequently Serviced Cars
SELECT ca.Make, ca.Model, COUNT(s.ServiceID) AS ServiceCount
FROM SERVICES s
JOIN CARS ca ON ca.CarID = s.CarID
GROUP BY ca.Make, ca.Model
ORDER BY ServiceCount DESC;
