/* Create database manually first, e.g.:
CREATE DATABASE IntercollegeEM;
GO
USE IntercollegeEM;
GO
*/

-- Tables
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
IF OBJECT_ID('dbo.Colleges', 'U') IS NOT NULL DROP TABLE dbo.Colleges;
IF OBJECT_ID('dbo.Events', 'U') IS NOT NULL DROP TABLE dbo.Events;
IF OBJECT_ID('dbo.Teachers', 'U') IS NOT NULL DROP TABLE dbo.Teachers;
IF OBJECT_ID('dbo.Students', 'U') IS NOT NULL DROP TABLE dbo.Students;
IF OBJECT_ID('dbo.Registrations', 'U') IS NOT NULL DROP TABLE dbo.Registrations;
IF OBJECT_ID('dbo.Attendance', 'U') IS NOT NULL DROP TABLE dbo.Attendance;
IF OBJECT_ID('dbo.Results', 'U') IS NOT NULL DROP TABLE dbo.Results;
IF OBJECT_ID('dbo.Payments', 'U') IS NOT NULL DROP TABLE dbo.Payments;

CREATE TABLE dbo.Users (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Email NVARCHAR(200) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(200) NOT NULL,
    Role NVARCHAR(20) NOT NULL CHECK (Role IN ('Admin','Teacher','Student')),
    CreatedAt DATETIME NOT NULL DEFAULT(GETDATE())
);

CREATE TABLE dbo.Colleges (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(200) NOT NULL,
    Address NVARCHAR(500) NULL,
    CreatedBy INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(Id),
    CreatedAt DATETIME NOT NULL DEFAULT(GETDATE())
);

CREATE TABLE dbo.Events (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    CollegeId INT NOT NULL FOREIGN KEY REFERENCES dbo.Colleges(Id),
    Name NVARCHAR(200) NOT NULL,
    Type NVARCHAR(20) NOT NULL CHECK (Type IN ('Indoor','Outdoor')),
    Description NVARCHAR(1000) NULL,
    StartDate DATETIME NULL,
    EndDate DATETIME NULL,
    TeacherId INT NULL, -- Event Head
    CreatedAt DATETIME NOT NULL DEFAULT(GETDATE())
);

CREATE TABLE dbo.Teachers (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(Id),
    FullName NVARCHAR(200) NOT NULL,
    Department NVARCHAR(200) NULL
);

CREATE TABLE dbo.Students (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(Id),
    FullName NVARCHAR(200) NOT NULL,
    RollNo NVARCHAR(50) NULL,
    Year NVARCHAR(50) NULL
);

CREATE TABLE dbo.Registrations (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EventId INT NOT NULL FOREIGN KEY REFERENCES dbo.Events(Id),
    StudentId INT NOT NULL FOREIGN KEY REFERENCES dbo.Students(Id),
    RegisteredAt DATETIME NOT NULL DEFAULT(GETDATE()),
    UNIQUE(EventId, StudentId)
);

CREATE TABLE dbo.Attendance (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EventId INT NOT NULL FOREIGN KEY REFERENCES dbo.Events(Id),
    StudentId INT NOT NULL FOREIGN KEY REFERENCES dbo.Students(Id),
    AttendedOn DATETIME NOT NULL DEFAULT(GETDATE()),
    RoundNo INT NOT NULL DEFAULT(1)
);

CREATE TABLE dbo.Results (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EventId INT NOT NULL FOREIGN KEY REFERENCES dbo.Events(Id),
    StudentId INT NOT NULL FOREIGN KEY REFERENCES dbo.Students(Id),
    Position INT NOT NULL CHECK (Position IN (1,2,3)),
    AwardedOn DATETIME NOT NULL DEFAULT(GETDATE())
);

CREATE TABLE dbo.Payments (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    RegistrationId INT NOT NULL FOREIGN KEY REFERENCES dbo.Registrations(Id),
    Amount DECIMAL(10,2) NOT NULL,
    PaidOn DATETIME NOT NULL DEFAULT(GETDATE()),
    Reference NVARCHAR(100) NULL
);

-- Seed users
INSERT INTO dbo.Users (Email, PasswordHash, Role) VALUES
('admin@demo.com', 'Admin@123', 'Admin'),
('teacher@demo.com', 'Teacher@123', 'Teacher'),
('student@demo.com', 'Student@123', 'Student');

-- Seed teacher/student profiles linked to users
INSERT INTO dbo.Teachers (UserId, FullName, Department) VALUES
((SELECT Id FROM dbo.Users WHERE Email='teacher@demo.com'), 'Demo Teacher', 'CSE');

INSERT INTO dbo.Students (UserId, FullName, RollNo, Year) VALUES
((SELECT Id FROM dbo.Users WHERE Email='student@demo.com'), 'Demo Student', 'STU001', 'II');

-- Seed a demo college
INSERT INTO dbo.Colleges (Name, Address, CreatedBy) VALUES
('Demo College', '123 College St', (SELECT Id FROM dbo.Users WHERE Email='admin@demo.com'));

-- Seed a demo event
INSERT INTO dbo.Events (CollegeId, Name, Type, Description, StartDate, EndDate, TeacherId)
VALUES(
    (SELECT TOP 1 Id FROM dbo.Colleges),
    'Intercollege Chess',
    'Indoor',
    'Classic chess tournament',
    DATEADD(day, 7, GETDATE()),
    DATEADD(day, 8, GETDATE()),
    (SELECT TOP 1 Id FROM dbo.Teachers)
);
