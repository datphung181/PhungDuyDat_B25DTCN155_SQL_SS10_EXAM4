CREATE DATABASE OPTIMAL_PHARMACEUTICALS;
USE OPTIMAL_PHARMACEUTICALS;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2026-12-01', 100),
('Paracetamol', 'B002', '2025-10-01', 150),
('Aspirin', 'B003', '2026-05-01', 200),
('Amoxicillin', 'B004', '2025-08-15', 80),
('Paracetamol', 'B005', '2024-12-01', 50);

CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN SELECT *FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date > '2025-01-01';

-- Index (B-Tree) chỉ hoạt động tốt khi tìm từ đầu chuỗi '%keyword%' có % ở đầu nên DB không biết bắt đầu tìm từ đâu
-- => phải quét toàn bộ bảng (Full Table Scan)
-- => Index không được sử dụng