/* =============================
   CREATE DATABASE
============================= */
CREATE DATABASE CarRentalDB;
GO
USE CarRentalDB;
GO

/* =============================
   TABLES
============================= */

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Email NVARCHAR(100) UNIQUE,
    Phone NVARCHAR(20)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name NVARCHAR(100),
    Email NVARCHAR(100),
    Phone NVARCHAR(20),
    Position NVARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

CREATE TABLE Manufacturers (
    ManufacturerID INT PRIMARY KEY,
    ManufacturerName NVARCHAR(100)
);

CREATE TABLE Models (
    ModelID INT PRIMARY KEY,
    ModelName NVARCHAR(100)
);

CREATE TABLE FuelTypes (
    FuelTypeID INT PRIMARY KEY,
    FuelTypeName NVARCHAR(50)
);

CREATE TABLE Cars (
    CarID INT PRIMARY KEY,
    ManufacturerID INT,
    ModelID INT,
    Year INT,
    PricePerDay DECIMAL(10,2),
    Color NVARCHAR(50),
    Mileage INT,
    Transmission NVARCHAR(20),
    FuelTypeID INT,
    Status NVARCHAR(20) CHECK (Status IN ('Available','Unavailable')),

    FOREIGN KEY (ManufacturerID) REFERENCES Manufacturers(ManufacturerID),
    FOREIGN KEY (ModelID) REFERENCES Models(ModelID),
    FOREIGN KEY (FuelTypeID) REFERENCES FuelTypes(FuelTypeID)
);

CREATE TABLE Rentals (
    RentalID INT PRIMARY KEY,
    CustomerID INT,
    CarID INT,
    RentalDate DATE,
    ReturnDate DATE,
    TotalPrice DECIMAL(10,2),

    CHECK (ReturnDate >= RentalDate),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    RentalID INT,
    PaymentDate DATE,
    Amount DECIMAL(10,2),
    Method NVARCHAR(50),

    FOREIGN KEY (RentalID) REFERENCES Rentals(RentalID)
);

/* =============================
   SAMPLE DATA
============================= */

INSERT INTO Customers VALUES
(1,'John','Doe','john.doe@example.com','1234567890'),
(2,'Jane','Smith','jane.smith@example.com','9876543210'),
(3,'Michael','Johnson','michael.johnson@example.com','1112223333'),
(4,'Emily','Williams','emily.williams@example.com','4445556666'),
(5,'Daniel','Brown','daniel.brown@example.com','7778889999'),
(6,'Olivia','Miller','olivia.miller@example.com','1110002222'),
(7,'James','Anderson','james.anderson@example.com','3334445555'),
(8,'Sophia','Wilson','sophia.wilson@example.com','6667778888');

INSERT INTO Employees VALUES
(1,'Nguyen An','an.nguyen@carrental.com','0901111111','Manager','2022-01-10',1500),
(2,'Tran Binh','binh.tran@carrental.com','0902222222','Staff','2022-03-15',900),
(3,'Le Chi','chi.le@carrental.com','0903333333','Staff','2023-05-20',850),
(4,'Pham Dung','dung.pham@carrental.com','0904444444','Accountant','2021-11-01',1200);

INSERT INTO Manufacturers VALUES
(1,'Toyota'),(2,'Honda'),(3,'Ford'),(4,'Chevrolet'),
(5,'Kia'),(6,'Hyundai'),(7,'BMW'),(8,'Mercedes');

INSERT INTO Models VALUES
(1,'Vios'),(2,'Camry'),(3,'Civic'),(4,'Accord'),
(5,'Mustang'),(6,'F-150'),(7,'Trailblazer'),
(8,'Sorento'),(9,'Sportage'),(10,'Santafe'),
(11,'320i'),(12,'X7'),(13,'E300 AMG'),(14,'GLB 200 AMG');

INSERT INTO FuelTypes VALUES
(1,'Gasoline'),(2,'Diesel');

INSERT INTO Cars VALUES
(1,1,1,2020,50,'Red',50000,'Manual',1,'Available'),
(2,1,2,2019,45,'Blue',40000,'Automatic',1,'Available'),
(3,2,3,2021,55,'Silver',30000,'Automatic',1,'Available'),
(4,2,4,2018,60,'Yellow',60000,'Manual',1,'Unavailable'),
(5,3,5,2022,70,'Black',20000,'Automatic',1,'Unavailable'),
(6,3,6,2020,55,'White',35000,'Automatic',2,'Unavailable'),
(7,4,7,2019,60,'Gray',40000,'Automatic',2,'Unavailable'),
(8,6,10,2021,65,'Red',30000,'Automatic',1,'Available'),
(9,5,9,2018,50,'Silver',50000,'Automatic',2,'Available'),
(10,5,8,2022,60,'Black',25000,'Automatic',2,'Available'),
(11,1,1,2022,70,'Blue',30000,'Automatic',1,'Available'),
(12,2,3,2022,80,'White',40000,'Automatic',1,'Available'),
(13,7,12,2021,90,'Black',35000,'Automatic',1,'Unavailable'),
(14,7,11,2022,85,'Silver',30000,'Automatic',1,'Available'),
(15,8,14,2023,75,'Green',10000,'Automatic',1,'Available'),
(16,8,13,2023,65,'Black',15000,'Automatic',2,'Available');

INSERT INTO Rentals 
(RentalID,CustomerID,CarID,RentalDate,ReturnDate,TotalPrice)
VALUES
(1,1,1,'2023-07-15','2023-07-18',150),
(2,2,2,'2023-07-16','2023-07-20',180),
(3,3,3,'2023-07-17','2023-07-19',110),
(4,1,4,'2023-07-18','2023-07-21',180),
(5,2,5,'2023-07-19','2023-07-22',210),
(6,3,6,'2023-07-20','2023-07-23',160),
(7,1,7,'2023-07-21','2023-07-24',190),
(8,2,8,'2023-07-22','2023-07-25',220),
(9,3,9,'2023-07-23','2023-07-26',170),
(10,1,10,'2023-07-24','2023-07-27',200),
(11,2,11,'2023-07-25','2023-07-28',230),
(12,3,12,'2023-07-26','2023-07-29',250),
(13,1,13,'2023-07-27','2023-07-30',270),
(14,2,14,'2023-07-28','2023-07-31',290),
(15,1,2,'2023-08-01','2023-08-05',225),
(16,1,3,'2023-08-10','2023-08-12',165);
