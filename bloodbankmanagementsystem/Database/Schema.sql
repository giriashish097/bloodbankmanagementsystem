-- =============================================
-- Blood Bank Management System Database Schema
-- Database: BloodBankDB
-- =============================================

-- Create Database
DROP DATABASE IF EXISTS BloodBankDB;
CREATE DATABASE BloodBankDB;
USE BloodBankDB;

-- Roles Table
CREATE TABLE IF NOT EXISTS Roles (
    RoleID INT AUTO_INCREMENT PRIMARY KEY,
    RoleName VARCHAR(50) NOT NULL UNIQUE,
    Description VARCHAR(255),
    CreatedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    IsActive TINYINT(1) DEFAULT 1
);

-- Users Table
CREATE TABLE IF NOT EXISTS Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    RoleID INT NOT NULL,
    IsActive TINYINT(1) DEFAULT 1,
    CreatedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    LastLoginDate DATETIME NULL,
    FOREIGN KEY (RoleID) REFERENCES Roles(RoleID)
);

-- Insert Default Roles
INSERT INTO Roles (RoleName, Description) VALUES
('Admin', 'System Administrator with full access'),
('Doctor', 'Medical Doctor with patient and blood management access'),
('Nurse', 'Nurse with limited patient and blood inventory access'),
('Lab Technician', 'Laboratory Technician for blood testing and processing'),
('Receptionist', 'Front desk receptionist with donor registration access');

-- Insert Default Users (Password: Pass@123 for all)
INSERT INTO Users (Username, Password, FullName, Email, Phone, RoleID) VALUES
('admin', 'Pass@123', 'System Administrator', 'admin@bloodbank.com', '1234567890', 1),
('doctor1', 'Pass@123', 'Dr. John Smith', 'doctor@bloodbank.com', '1234567891', 2),
('nurse1', 'Pass@123', 'Mary Johnson', 'nurse@bloodbank.com', '1234567892', 3),
('labtech1', 'Pass@123', 'Robert Williams', 'lab@bloodbank.com', '1234567893', 4),
('reception1', 'Pass@123', 'Sarah Davis', 'reception@bloodbank.com', '1234567894', 5);

-- Blood Groups Table
CREATE TABLE IF NOT EXISTS BloodGroups (
    BloodGroupID INT AUTO_INCREMENT PRIMARY KEY,
    BloodGroup VARCHAR(10) NOT NULL UNIQUE,
    Description VARCHAR(100)
);

INSERT INTO BloodGroups (BloodGroup, Description) VALUES
('A+', 'A Positive'),
('A-', 'A Negative'),
('B+', 'B Positive'),
('B-', 'B Negative'),
('AB+', 'AB Positive'),
('AB-', 'AB Negative'),
('O+', 'O Positive'),
('O-', 'O Negative');

-- Donors Table (Updated with Barcode)
CREATE TABLE IF NOT EXISTS Donors (
    DonorID INT AUTO_INCREMENT PRIMARY KEY,
    DonorCode VARCHAR(50) UNIQUE NOT NULL,
    Barcode TEXT,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Gender ENUM('Male', 'Female', 'Other') NOT NULL,
    BloodGroupID INT NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100),
    Address TEXT,
    City VARCHAR(50),
    State VARCHAR(50),
    ZipCode VARCHAR(10),
    IDProofType VARCHAR(50),
    IDProofNumber VARCHAR(50),
    LastDonationDate DATE,
    TotalDonations INT DEFAULT 0,
    MedicalConditions TEXT,
    IsEligible TINYINT(1) DEFAULT 1,
    IsActive TINYINT(1) DEFAULT 1,
    RegisteredDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    RegisteredBy INT,
    FOREIGN KEY (BloodGroupID) REFERENCES BloodGroups(BloodGroupID),
    FOREIGN KEY (RegisteredBy) REFERENCES Users(UserID)
);

-- Blood Inventory Table
CREATE TABLE IF NOT EXISTS BloodInventory (
    InventoryID INT AUTO_INCREMENT PRIMARY KEY,
    BloodGroupID INT NOT NULL,
    UnitsAvailable INT DEFAULT 0,
    LastUpdated DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (BloodGroupID) REFERENCES BloodGroups(BloodGroupID)
);

-- Initialize Blood Inventory
INSERT INTO BloodInventory (BloodGroupID, UnitsAvailable)
SELECT BloodGroupID, 0 FROM BloodGroups;

-- Blood Donations Table (Updated with Barcode)
CREATE TABLE IF NOT EXISTS BloodDonations (
    DonationID INT AUTO_INCREMENT PRIMARY KEY,
    DonationCode VARCHAR(50) UNIQUE NOT NULL,
    Barcode TEXT,
    DonorID INT NOT NULL,
    DonationDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    BloodGroupID INT NOT NULL,
    UnitsCollected DECIMAL(5,2) NOT NULL,
    BloodBagNumber VARCHAR(50),
    Status ENUM('Collected', 'Tested', 'Approved', 'Rejected', 'Used', 'Expired') DEFAULT 'Collected',
    CollectedBy INT,
    TestedBy INT,
    TestedDate DATETIME,
    ExpiryDate DATE,
    HemoglobinLevel DECIMAL(4,2),
    HIV ENUM('Positive', 'Negative'),
    HBV ENUM('Positive', 'Negative'),
    HCV ENUM('Positive', 'Negative'),
    Syphilis ENUM('Positive', 'Negative'),
    Malaria ENUM('Positive', 'Negative'),
    TestResults TEXT,
    RejectionReason TEXT,
    Notes TEXT,
    FOREIGN KEY (DonorID) REFERENCES Donors(DonorID),
    FOREIGN KEY (BloodGroupID) REFERENCES BloodGroups(BloodGroupID),
    FOREIGN KEY (CollectedBy) REFERENCES Users(UserID),
    FOREIGN KEY (TestedBy) REFERENCES Users(UserID)
);

-- Patients Table
CREATE TABLE IF NOT EXISTS Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    PatientCode VARCHAR(50) UNIQUE NOT NULL,
    QRCode TEXT,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Gender ENUM('Male', 'Female', 'Other') NOT NULL,
    BloodGroupID INT NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100),
    Address TEXT,
    City VARCHAR(50),
    State VARCHAR(50),
    ZipCode VARCHAR(10),
    EmergencyContact VARCHAR(100),
    EmergencyPhone VARCHAR(20),
    MedicalHistory TEXT,
    Allergies TEXT,
    IsActive TINYINT(1) DEFAULT 1,
    RegisteredDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    RegisteredBy INT,
    FOREIGN KEY (BloodGroupID) REFERENCES BloodGroups(BloodGroupID),
    FOREIGN KEY (RegisteredBy) REFERENCES Users(UserID)
);

-- Blood Requests Table (Updated)
CREATE TABLE IF NOT EXISTS BloodRequests (
    RequestID INT AUTO_INCREMENT PRIMARY KEY,
    RequestCode VARCHAR(50) UNIQUE NOT NULL,
    PatientID INT,
    BloodGroupID INT NOT NULL,
    UnitsRequired DECIMAL(5,2) NOT NULL,
    RequestDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    RequiredByDate DATE NOT NULL,
    Priority ENUM('Normal', 'Urgent', 'Emergency') DEFAULT 'Normal',
    Status ENUM('Pending', 'Approved', 'Fulfilled', 'Rejected', 'Cancelled') DEFAULT 'Pending',
    Reason TEXT,
    RequestedBy INT,
    ApprovedBy INT,
    FulfilledBy INT,
    FulfilledDate DATETIME,
    Notes TEXT,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (BloodGroupID) REFERENCES BloodGroups(BloodGroupID),
    FOREIGN KEY (RequestedBy) REFERENCES Users(UserID),
    FOREIGN KEY (ApprovedBy) REFERENCES Users(UserID),
    FOREIGN KEY (FulfilledBy) REFERENCES Users(UserID)
);

-- Blood Transfusions Table
CREATE TABLE IF NOT EXISTS BloodTransfusions (
    TransfusionID INT AUTO_INCREMENT PRIMARY KEY,
    TransfusionCode VARCHAR(50) UNIQUE NOT NULL,
    RequestID INT NOT NULL,
    PatientID INT NOT NULL,
    DonationID INT NOT NULL,
    BloodGroupID INT NOT NULL,
    UnitsTransfused DECIMAL(5,2) NOT NULL,
    TransfusionDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    AdministeredBy INT,
    PreVitals TEXT,
    PostVitals TEXT,
    Reaction ENUM('None', 'Mild', 'Moderate', 'Severe'),
    ReactionDetails TEXT,
    Status ENUM('Scheduled', 'InProgress', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    Notes TEXT,
    FOREIGN KEY (RequestID) REFERENCES BloodRequests(RequestID),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DonationID) REFERENCES BloodDonations(DonationID),
    FOREIGN KEY (BloodGroupID) REFERENCES BloodGroups(BloodGroupID),
    FOREIGN KEY (AdministeredBy) REFERENCES Users(UserID)
);

-- Blood Components Table
CREATE TABLE IF NOT EXISTS BloodComponents (
    ComponentID INT AUTO_INCREMENT PRIMARY KEY,
    ComponentName VARCHAR(100) NOT NULL,
    Description TEXT,
    ShelfLife INT,
    IsActive TINYINT(1) DEFAULT 1
);

INSERT INTO BloodComponents (ComponentName, Description, ShelfLife) VALUES
('Whole Blood', 'Complete blood with all components', 35),
('Packed Red Blood Cells', 'Red blood cells separated from plasma', 42),
('Fresh Frozen Plasma', 'Plasma frozen within 8 hours', 365),
('Platelets', 'Platelet concentrate', 5),
('Cryoprecipitate', 'Clotting factors concentrate', 365);

-- Donation Components Table
CREATE TABLE IF NOT EXISTS DonationComponents (
    DonationComponentID INT AUTO_INCREMENT PRIMARY KEY,
    DonationID INT NOT NULL,
    ComponentID INT NOT NULL,
    ComponentCode VARCHAR(50) UNIQUE NOT NULL,
    Barcode TEXT,
    UnitsAvailable DECIMAL(5,2) NOT NULL,
    Status ENUM('Available', 'Reserved', 'Used', 'Expired', 'Discarded') DEFAULT 'Available',
    ExpiryDate DATE,
    StorageLocation VARCHAR(100),
    FOREIGN KEY (DonationID) REFERENCES BloodDonations(DonationID),
    FOREIGN KEY (ComponentID) REFERENCES BloodComponents(ComponentID)
);

-- Medical Reports Table
CREATE TABLE IF NOT EXISTS MedicalReports (
    ReportID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT NOT NULL,
    ReportType VARCHAR(100) NOT NULL,
    ReportDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Diagnosis TEXT,
    Prescription TEXT,
    LabResults TEXT,
    DoctorNotes TEXT,
    CreatedBy INT,
    AttachmentPath VARCHAR(255),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (CreatedBy) REFERENCES Users(UserID)
);

-- Appointments Table
CREATE TABLE IF NOT EXISTS Appointments (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    DonorID INT,
    AppointmentDate DATETIME NOT NULL,
    AppointmentType ENUM('Donation', 'Checkup', 'Consultation') DEFAULT 'Donation',
    Status ENUM('Scheduled', 'Confirmed', 'Completed', 'Cancelled', 'NoShow') DEFAULT 'Scheduled',
    Notes TEXT,
    ScheduledBy INT,
    FOREIGN KEY (DonorID) REFERENCES Donors(DonorID),
    FOREIGN KEY (ScheduledBy) REFERENCES Users(UserID)
);

-- Notifications Table
CREATE TABLE IF NOT EXISTS Notifications (
    NotificationID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    Title VARCHAR(200) NOT NULL,
    Message TEXT NOT NULL,
    Type ENUM('Info', 'Warning', 'Alert', 'Success') DEFAULT 'Info',
    IsRead TINYINT(1) DEFAULT 0,
    CreatedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- Audit Log Table
CREATE TABLE IF NOT EXISTS AuditLog (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    Action VARCHAR(100) NOT NULL,
    TableName VARCHAR(50),
    RecordID INT,
    Description TEXT,
    IPAddress VARCHAR(50),
    LogDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);


-- Add Age column to Patients table
ALTER TABLE Patients ADD COLUMN Age INT AFTER DateOfBirth;


-- Add FulfilledDate column to BloodRequests table
ALTER TABLE BloodRequests ADD COLUMN FulfilledDate DATETIME NULL AFTER RequiredBy;
