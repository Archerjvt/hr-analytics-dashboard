-- HR Analytics Dashboard - Database Schema
-- Author: Vijay Teli
-- Purpose: Relational data model for workforce analytics

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    DivisionName VARCHAR(100),
    CostCenter VARCHAR(20),
    ManagerID INT
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    HireDate DATE NOT NULL,
    TerminationDate DATE NULL,
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID),
    JobTitle VARCHAR(100),
    JobLevel VARCHAR(20),
    EmploymentStatus VARCHAR(20) DEFAULT 'Active',
    Location VARCHAR(100),
    Gender VARCHAR(20),
    Ethnicity VARCHAR(50),
    Salary DECIMAL(12,2),
    ManagerID INT,
    CreatedDate DATETIME DEFAULT GETDATE(),
    ModifiedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE Positions (
    PositionID INT PRIMARY KEY,
    PositionTitle VARCHAR(100) NOT NULL,
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID),
    JobLevel VARCHAR(20),
    MinSalary DECIMAL(12,2),
    MaxSalary DECIMAL(12,2),
    IsOpen BIT DEFAULT 0,
    PostedDate DATE,
    FilledDate DATE
);

CREATE TABLE TerminationReasons (
    ReasonID INT PRIMARY KEY,
    EmployeeID INT FOREIGN KEY REFERENCES Employees(EmployeeID),
    TerminationType VARCHAR(20),
    TerminationReason VARCHAR(100),
    TerminationDate DATE,
    IsVoluntary BIT
);

CREATE INDEX IX_Employees_DepartmentID ON Employees(DepartmentID);
CREATE INDEX IX_Employees_HireDate ON Employees(HireDate);
CREATE INDEX IX_Employees_Status ON Employees(EmploymentStatus);
CREATE INDEX IX_Employees_TermDate ON Employees(TerminationDate);
