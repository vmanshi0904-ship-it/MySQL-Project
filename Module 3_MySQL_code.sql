CREATE DATABASE SchoolFeeDB;

USE SchoolFeeDB;

CREATE TABLE Classes (
    ClassID INT PRIMARY KEY AUTO_INCREMENT,
    ClassName VARCHAR(30) NOT NULL
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentName VARCHAR(100),
    Gender VARCHAR(10),
    Phone VARCHAR(15),
    ClassID INT,
    FOREIGN KEY (ClassID)
    REFERENCES Classes(ClassID)
);

CREATE TABLE Fee_Structure (
    FeeID INT PRIMARY KEY AUTO_INCREMENT,
    ClassID INT,
    TotalFee DECIMAL(10,2),
    FOREIGN KEY (ClassID)
    REFERENCES Classes(ClassID)
);

CREATE TABLE Installments (
    InstallmentID INT PRIMARY KEY AUTO_INCREMENT,
    FeeID INT,
    InstallmentNo INT,
    Amount DECIMAL(10,2),
    DueDate DATE,
    FOREIGN KEY (FeeID)
    REFERENCES Fee_Structure(FeeID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    AmountPaid DECIMAL(10,2),
    PaymentDate DATE,
    PaymentMode VARCHAR(30),
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID)
);

CREATE TABLE Receipts (
    ReceiptID INT PRIMARY KEY AUTO_INCREMENT,
    PaymentID INT,
    ReceiptDate DATE,
    FOREIGN KEY (PaymentID)
    REFERENCES Payments(PaymentID)
);

INSERT INTO Classes (ClassName)
VALUES
('Class 9'),
('Class 10'),
('Class 11'),
('Class 12');

INSERT INTO Students
(StudentName, Gender, Phone, ClassID)
VALUES
('Aarav Sharma', 'Male', '9876543210', 1),
('Priya Verma', 'Female', '9876543211', 2),
('Rahul Kumar', 'Male', '9876543212', 3),
('Neha Singh', 'Female', '9876543213', 4),
('Anjali Sharma', 'Female', '9876543214', 1);

INSERT INTO Fee_Structure (ClassID, TotalFee)
VALUES
(1, 30000),
(2, 35000),
(3, 40000),
(4, 45000);

INSERT INTO Installments
(FeeID, InstallmentNo, Amount, DueDate)
VALUES
(1, 1, 10000, '2026-07-15'),
(1, 2, 10000, '2026-10-15'),
(1, 3, 10000, '2027-01-15'),
(2, 1, 15000, '2026-07-15'),
(2, 2, 10000, '2026-10-15'),
(2, 3, 10000, '2027-01-15');

INSERT INTO Payments
(StudentID, AmountPaid, PaymentDate, PaymentMode)
VALUES
(1, 10000, '2026-07-10', 'Cash'),
(2, 15000, '2026-07-12', 'Online'),
(3, 20000, '2026-07-15', 'UPI'),
(4, 10000, '2026-07-18', 'Cash'),
(5, 5000, '2026-07-20', 'Online');

INSERT INTO Receipts (PaymentID, ReceiptDate)
VALUES
(1, '2026-07-10'),
(2, '2026-07-12'),
(3, '2026-07-15'),
(4, '2026-07-18'),
(5, '2026-07-20');

SELECT * FROM Students;

SELECT
S.StudentID,
S.StudentName,
C.ClassName
FROM Students S
JOIN Classes C
ON S.ClassID = C.ClassID;

SELECT
C.ClassName,
F.TotalFee
FROM Classes C
JOIN Fee_Structure F
ON C.ClassID = F.ClassID;

SELECT
S.StudentName,
SUM(P.AmountPaid) AS TotalPaid
FROM Students S
LEFT JOIN Payments P
ON S.StudentID = P.StudentID
GROUP BY S.StudentID, S.StudentName;

SELECT
S.StudentName,
F.TotalFee,
COALESCE(SUM(P.AmountPaid), 0) AS Paid,
F.TotalFee - COALESCE(SUM(P.AmountPaid), 0) AS Pending
FROM Students S
JOIN Fee_Structure F
ON S.ClassID = F.ClassID
LEFT JOIN Payments P
ON S.StudentID = P.StudentID
GROUP BY S.StudentID, S.StudentName, F.TotalFee;

SELECT
S.StudentName,
P.AmountPaid,
P.PaymentDate,
P.PaymentMode
FROM Students S
JOIN Payments P
ON S.StudentID = P.StudentID;

SELECT
R.ReceiptID,
S.StudentName,
P.AmountPaid,
R.ReceiptDate
FROM Receipts R
JOIN Payments P
ON R.PaymentID = P.PaymentID
JOIN Students S
ON P.StudentID = S.StudentID;








