CREATE DATABASE Hospital_Index_Test;
USE Hospital_Index_Test;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT
);

-- tạo procedure chèn dữ liệu
DELIMITER $$

CREATE PROCEDURE InsertPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients(Full_Name, Phone, Age)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i, 7, '0')),
            FLOOR(RAND() * 80) + 1
        );

        SET i = i + 1;
    END WHILE;
END $$

DELIMITER ;

-- chạy procedure
CALL InsertPatients();

-- kiểm tra dữ liệu
SELECT COUNT(*) FROM Patients;

-- tìm kiếm trước khi có index
EXPLAIN
SELECT * 
FROM Patients
WHERE Phone = '0900001000';

-- tạo index cho phone
CREATE INDEX idx_phone
ON Patients(Phone);

-- tìm kiếm sau khi có index
EXPLAIN
SELECT * 
FROM Patients
WHERE Phone = '0900001000';

-- test insert khi có index
DELIMITER $$

CREATE PROCEDURE Insert1000_WithIndex()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO
        INSERT INTO Patients(Full_Name, Phone, Age)
        VALUES (
            CONCAT('New Patient ', i),
            CONCAT('091', LPAD(i, 7, '0')),
            FLOOR(RAND() * 80) + 1
        );

        SET i = i + 1;
    END WHILE;
END $$

DELIMITER ;

CALL Insert1000_WithIndex();

-- xóa index
DROP INDEX idx_phone ON Patients;

-- test insert khi không có index
DELIMITER $$

CREATE PROCEDURE Insert1000_NoIndex()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO
        INSERT INTO Patients(Full_Name, Phone, Age)
        VALUES (
            CONCAT('No Index Patient ', i),
            CONCAT('092', LPAD(i, 7, '0')),
            FLOOR(RAND() * 80) + 1
        );

        SET i = i + 1;
    END WHILE;
END $$

DELIMITER ;

CALL Insert1000_NoIndex();
