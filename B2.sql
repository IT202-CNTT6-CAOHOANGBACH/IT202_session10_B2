CREATE DATABASE CNTT6_IT202_SESSION10;
USE CNTT6_IT202_SESSION10;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', LPAD(i, 7, '0')), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

EXPLAIN SELECT * FROM Patients WHERE Phone = '0900001000';

CREATE INDEX idx_phone ON Patients(Phone);

EXPLAIN SELECT * FROM Patients WHERE Phone = '0900001000';

DELIMITER //
CREATE PROCEDURE InsertTestData()
BEGIN
    DECLARE j INT DEFAULT 1;
    WHILE j <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('New Patient ', j), CONCAT('091', LPAD(j, 7, '0')), FLOOR(RAND()*100), 'Ha Noi');
        SET j = j + 1;
    END WHILE;
END //
DELIMITER ;

CALL InsertTestData();

DROP INDEX idx_phone ON Patients;

CALL InsertTestData();
