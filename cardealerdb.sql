-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 25, 2025 at 09:28 PM
-- Server version: 10.4.20-MariaDB
-- PHP Version: 8.0.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cardealerdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `CarID` int(11) NOT NULL,
  `Make` varchar(50) NOT NULL,
  `Model` varchar(50) NOT NULL,
  `Year` int(11) NOT NULL,
  `Colour` varchar(30) DEFAULT NULL,
  `Mileage` int(11) DEFAULT NULL CHECK (`Mileage` >= 0),
  `FuelType` enum('Petrol','Diesel','Hybrid','Electric') NOT NULL,
  `Transmission` enum('Manual','Automatic') NOT NULL,
  `Price` decimal(10,2) DEFAULT NULL CHECK (`Price` >= 0),
  `Status` enum('Available','Sold') NOT NULL DEFAULT 'Available',
  `PurchaseDate` date NOT NULL
) ;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`CarID`, `Make`, `Model`, `Year`, `Colour`, `Mileage`, `FuelType`, `Transmission`, `Price`, `Status`, `PurchaseDate`) VALUES
(1, 'Toyota', 'Corolla GLi', 2018, 'White', 45000, 'Petrol', 'Manual', '2450000.00', 'Available', '2023-01-12'),
(2, 'Honda', 'Civic Oriel', 2020, 'Black', 30000, 'Petrol', 'Automatic', '4850000.00', 'Sold', '2023-02-15'),
(3, 'Suzuki', 'Cultus VXL', 2019, 'Silver', 38000, 'Petrol', 'Manual', '1850000.00', 'Available', '2023-03-18'),
(4, 'Toyota', 'Yaris ATIV', 2021, 'Blue', 15000, 'Petrol', 'Automatic', '3150000.00', 'Available', '2023-04-20'),
(5, 'Honda', 'City Aspire', 2017, 'White', 52000, 'Petrol', 'Manual', '2250000.00', 'Sold', '2023-02-10'),
(6, 'Suzuki', 'Alto VXR', 2022, 'Red', 8000, 'Petrol', 'Manual', '1750000.00', 'Available', '2023-05-12'),
(7, 'Kia', 'Sportage AWD', 2021, 'Grey', 20000, 'Petrol', 'Automatic', '6200000.00', 'Available', '2023-05-18'),
(8, 'Hyundai', 'Tucson GLS', 2022, 'White', 12000, 'Petrol', 'Automatic', '6800000.00', 'Sold', '2023-03-22'),
(9, 'Toyota', 'Prado TX', 2015, 'Black', 85000, 'Diesel', 'Automatic', '13800000.00', 'Available', '2023-06-02'),
(10, 'Honda', 'Vezel Hybrid', 2018, 'Silver', 40000, 'Hybrid', 'Automatic', '5200000.00', 'Available', '2023-06-20'),
(11, 'Suzuki', 'Wagon R VXL', 2020, 'Blue', 25000, 'Petrol', 'Manual', '1900000.00', 'Available', '2023-05-01'),
(12, 'Toyota', 'Aqua Hybrid', 2019, 'White', 30000, 'Hybrid', 'Automatic', '3550000.00', 'Sold', '2023-02-28'),
(13, 'Honda', 'BR-V', 2019, 'Brown', 36000, 'Petrol', 'Automatic', '3750000.00', 'Available', '2023-03-12'),
(14, 'Kia', 'Picanto AT', 2021, 'Yellow', 17000, 'Petrol', 'Automatic', '2100000.00', 'Available', '2023-05-10'),
(15, 'Toyota', 'Fortuner Sigma 4', 2020, 'Black', 22000, 'Diesel', 'Automatic', '11200000.00', 'Available', '2023-04-15');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `CustomerID` int(11) NOT NULL,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `Address` varchar(200) NOT NULL,
  `City` varchar(100) NOT NULL,
  `Postcode` varchar(10) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`CustomerID`, `FirstName`, `LastName`, `Address`, `City`, `Postcode`, `Phone`, `Email`) VALUES
(1, 'Ahmed', 'Raza', 'Street 12, Model Town', 'Lahore', '54000', '03110000001', 'ahmed.raza@gmail.com'),
(2, 'Sana', 'Khalid', 'House 22, F-10', 'Islamabad', '44000', '03110000002', 'sana.khalid@gmail.com'),
(3, 'Hamza', 'Butt', 'Gulshan Block 3', 'Karachi', '75500', '03110000003', 'hamza.butt@yahoo.com'),
(4, 'Ayesha', 'Nadeem', 'Street 5, Bahria Town', 'Lahore', '53720', '03110000004', 'ayesha.nadeem@gmail.com'),
(5, 'Talha', 'Shah', 'G-9/1', 'Islamabad', '44000', '03110000005', 'talha.shah@gmail.com'),
(6, 'Zain', 'Ali', 'Saddar Cantt', 'Rawalpindi', '46000', '03110000006', 'zain.ali@gmail.com'),
(7, 'Hira', 'Zafar', 'Clifton Block 5', 'Karachi', '75600', '03110000007', 'hira.zafar@gmail.com'),
(8, 'Osama', 'Khan', 'Wapda Town Phase 1', 'Lahore', '54770', '03110000008', 'osama.khan@gmail.com'),
(9, 'Fatima', 'Babar', 'Bahria Phase 4', 'Rawalpindi', '46220', '03110000009', 'fatima.babar@gmail.com'),
(10, 'Ali', 'Jafari', 'Street 4, Johar Town', 'Lahore', '54782', '03110000010', 'ali.jafari@gmail.com'),
(11, 'Raheel', 'Siddiqui', 'DHA Phase 6', 'Karachi', '75550', '03110000011', 'raheel.siddiqui@gmail.com'),
(12, 'Mehwish', 'Sultan', 'F-11/3', 'Islamabad', '44000', '03110000012', 'mehwish.sultan@gmail.com'),
(13, 'Shahzaib', 'Khan', 'Cantt Area', 'Peshawar', '25000', '03110000013', 'shahzaib.khan@gmail.com'),
(14, 'Hassan', 'Farooq', 'Quetta Cantt', 'Quetta', '87300', '03110000014', 'hassan.farooq@gmail.com'),
(15, 'Zoya', 'Saleem', 'Bahria Town', 'Karachi', '75260', '03110000015', 'zoya.saleem@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `SaleID` int(11) NOT NULL,
  `CarID` int(11) NOT NULL,
  `CustomerID` int(11) NOT NULL,
  `StaffID` int(11) DEFAULT NULL,
  `SaleDate` date NOT NULL,
  `SalePrice` decimal(10,2) DEFAULT NULL CHECK (`SalePrice` >= 0),
  `PaymentMethod` enum('Cash','Card','Finance') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`SaleID`, `CarID`, `CustomerID`, `StaffID`, `SaleDate`, `SalePrice`, `PaymentMethod`) VALUES
(1, 2, 1, 1, '2023-06-10', '4800000.00', 'Card'),
(2, 5, 3, 2, '2023-06-15', '2200000.00', 'Cash'),
(3, 8, 6, 4, '2023-06-20', '6700000.00', 'Finance'),
(4, 12, 2, 5, '2023-06-25', '3500000.00', 'Card'),
(5, 1, 4, 10, '2023-07-11', '2400000.00', 'Cash'),
(6, 3, 8, 11, '2023-07-12', '1800000.00', 'Card'),
(7, 6, 9, 3, '2023-07-13', '1700000.00', 'Cash'),
(8, 7, 10, 6, '2023-07-14', '6100000.00', 'Finance'),
(9, 9, 11, 8, '2023-07-15', '13500000.00', 'Card'),
(10, 10, 14, 9, '2023-07-16', '5100000.00', 'Cash'),
(11, 11, 12, 7, '2023-07-17', '1850000.00', 'Card'),
(12, 13, 13, 15, '2023-07-18', '3650000.00', 'Finance');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `ServiceID` int(11) NOT NULL,
  `CarID` int(11) NOT NULL,
  `StaffID` int(11) DEFAULT NULL,
  `ServiceDate` date NOT NULL,
  `ServiceType` varchar(100) NOT NULL,
  `ServiceCost` decimal(10,2) DEFAULT NULL CHECK (`ServiceCost` >= 0),
  `Notes` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`ServiceID`, `CarID`, `StaffID`, `ServiceDate`, `ServiceType`, `ServiceCost`, `Notes`) VALUES
(1, 1, 3, '2023-07-01', 'Oil Change', '6000.00', 'Routine maintenance'),
(2, 2, 4, '2023-07-02', 'Engine Tuning', '15000.00', 'Performance tuning before delivery'),
(3, 3, 7, '2023-07-03', 'Brake Service', '8000.00', 'Front brake pads replaced'),
(4, 4, 9, '2023-07-04', 'AC Service', '5000.00', 'Cooling reduced'),
(5, 5, 3, '2023-07-05', 'General Inspection', '3000.00', 'Pre-sale check'),
(6, 6, 7, '2023-07-06', 'Wheel Alignment', '2500.00', 'Steering vibration issue'),
(7, 7, 4, '2023-07-07', 'Oil Change', '6000.00', 'Routine service'),
(8, 8, 9, '2023-07-08', 'Suspension Repair', '12000.00', 'Rear shocks replaced'),
(9, 9, 3, '2023-07-09', 'Engine Overhaul', '35000.00', 'Major service'),
(10, 10, 7, '2023-07-10', 'Battery Replacement', '9000.00', 'Hybrid battery check'),
(11, 11, 4, '2023-07-11', 'Tyre Replacement', '22000.00', 'All four tyres replaced'),
(12, 12, 9, '2023-07-12', 'Hybrid Maintenance', '18000.00', 'ECU software update'),
(13, 13, 3, '2023-07-13', 'Detailing', '4000.00', 'Interior + exterior detailing'),
(14, 14, 7, '2023-07-14', 'Oil Change', '6000.00', 'Routine check'),
(15, 15, 4, '2023-07-15', 'Brake Replacement', '15000.00', 'Rear brake pads replaced');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `StaffID` int(11) NOT NULL,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `JobTitle` varchar(50) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`StaffID`, `FirstName`, `LastName`, `JobTitle`, `Phone`, `Email`) VALUES
(1, 'Muhammad', 'Qasim', 'Sales Executive', '03001234501', 'mqasim@drivesmart.pk'),
(2, 'Naveed', 'Ashraf', 'Sales Manager', '03001234502', 'nashraf@drivesmart.pk'),
(3, 'Saad', 'Umar', 'Mechanic', '03001234503', 'saad.umar@drivesmart.pk'),
(4, 'Muhammad', 'Aurang Zaib', 'Senior Mechanic', '03001234504', 'aurang.zaib@drivesmart.pk'),
(5, 'Muhammad', 'Fahad Saeed', 'Customer Service Officer', '03001234505', 'fahad.saeed@drivesmart.pk'),
(6, 'Adeel', 'Khan', 'Sales Executive', '03001234506', 'adeel.khan@drivesmart.pk'),
(7, 'Imran', 'Malik', 'Mechanic', '03001234507', 'imran.malik@drivesmart.pk'),
(8, 'Usman', 'Sheikh', 'Sales Advisor', '03001234508', 'usman.sheikh@drivesmart.pk'),
(9, 'Bilal', 'Rafiq', 'Mechanic', '03001234509', 'bilal.rafiq@drivesmart.pk'),
(10, 'Khurram', 'Shahzad', 'Sales Advisor', '03001234510', 'khurram.shahzad@drivesmart.pk'),
(11, 'Hassan', 'Javed', 'Technician', '03001234511', 'hassan.javed@drivesmart.pk'),
(12, 'Ahsan', 'Iqbal', 'Sales Consultant', '03001234512', 'ahsan.iqbal@drivesmart.pk'),
(13, 'Sami', 'Mehmood', 'Mechanic', '03001234513', 'sami.mehmood@drivesmart.pk'),
(14, 'Shahid', 'Munir', 'Workshop Supervisor', '03001234514', 'shahid.munir@drivesmart.pk'),
(15, 'Junaid', 'Akhtar', 'Sales Executive', '03001234515', 'junaid.akhtar@drivesmart.pk');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`CarID`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`SaleID`),
  ADD UNIQUE KEY `CarID` (`CarID`),
  ADD KEY `fk_sales_customer` (`CustomerID`),
  ADD KEY `fk_sales_staff` (`StaffID`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`ServiceID`),
  ADD KEY `fk_services_car` (`CarID`),
  ADD KEY `fk_services_staff` (`StaffID`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`StaffID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `CarID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `CustomerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `SaleID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `ServiceID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `StaffID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `fk_sales_car` FOREIGN KEY (`CarID`) REFERENCES `cars` (`CarID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sales_customer` FOREIGN KEY (`CustomerID`) REFERENCES `customers` (`CustomerID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sales_staff` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `fk_services_car` FOREIGN KEY (`CarID`) REFERENCES `cars` (`CarID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_services_staff` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
