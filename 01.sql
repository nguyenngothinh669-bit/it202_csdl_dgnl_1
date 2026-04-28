CREATE database  SalesManagement_db ; 
USE SalesManagement_db ; 

CREATE TABLE Customers (
	MaKh VARCHAR(10) PRIMARY KEY ,
    Hoten VARCHAR(100) NOT NULL , 
    Email VARCHAR (100) UNIQUE , 
    Phone VARCHAR (15) UNIQUE , 
    DiaChi VARCHAR(255) 
); 

CREATE TABLE Products (
	MaSp VARCHAR(10) PRIMARY KEY , 
    TenSP VARCHAR (100) NOT NULL , 
    HangSanXuat VARCHAR(50) , 
    DonGia DECIMAL (15, 2) CHECK (DonGia >= 0) , 
    SoLuongTon INT DEFAULT 0 CHECK (SoLuongTon >= 0 ) 
) ;  

CREATE TABLE Orders (
	MaDh VARCHAR(10) PRIMARY KEY , 
    NgayDat DATE DEFAULT (CURRENT_DATE) , 
    TongTien DECIMAL (15,2) DEFAULT 0 CHECK (TongTien >= 0 ) , 
    
    MaKh VARCHAR(10) NOT NULL , 
    FOREIGN KEY (MaKh) REFERENCES Customers(MaKh) 
    ON UPDATE CASCADE 
) ; 

CREATE TABLE Order_Detail (
	MaDh VARCHAR(10) , 
    MaSp VARCHAR(10) , 
    SoLuongMua INT NOT NULL CHECK (SoLuongMua >= 0 ) , 
    GiaBan DECIMAL (15,2) NOT NULL CHECK (GiaBan >= 0 ) , 
    
    PRIMARY KEY (MaDh, MaSp ) , 
    
    FOREIGN KEY (MaDh) REFERENCES Orders(MaDh) ON DELETE CASCADE ON UPDATE CASCADE , 
    FOREIGN KEY (MaSp) REFERENCES Products(MaSp) ON UPDATE CASCADE 
); 

ALTER TABLE Orders 
ADD GhiChu TEXT ; 

ALTER TABLE Products 
RENAME COLUMN HangSanXuat to NhaSanXuat ; 

DROP TABLE Order_Detail ; 
Drop TABLE Orders ; 

INSERT INTO Customers (MaKh, Hoten, Email, Phone, DiaChi) VALUES 
('KH01', 'Nguyễn Ngô Quốc Thịnh', 'thinh.it@gmail.com', '0901112223', 'TP. Hồ Chí Minh'),
('KH02', 'Trần Minh Tâm', 'tam.tran@outlook.com', NULL, 'Đà Nẵng'),
('KH03', 'Lê Hoàng Nam', 'nam.le@yahoo.com', '0912345678', 'Hà Nội'),
('KH04', 'Phạm Thanh Thủy', 'thuy.pham@gmail.com', '0988888888', 'Cần Thơ'),
('KH05', 'Võ Văn Hùng', 'hung.vo@gmail.com', NULL, 'Hải Phòng') ; 

INSERT INTO Products (MaSp , TenSp , NhaSanXuat, DonGia, SoLuongTon) VALUES 
('SP01', 'MacBook Air M2', 'Apple', 26000000, 15),
('SP02', 'iPhone 15 Pro Max', 'Apple', 32000000, 10),
('SP03', 'Bàn phím cơ AKKO 3068', 'Akko', 1800000, 40),
('SP04', 'Màn hình LG 27UP850', 'LG', 11500000, 8),
('SP05', 'Chuột Logitech MX Master 3S', 'Logitech', 2500000, 25); 

INSERT INTO Orders (MaDh , NgayDat , TongTien , MaKh , GhiChu) VALUES 
('DH001', '2026-04-20', 26000000, 'KH01', 'Khách quen, tặng thêm lót chuột'),
('DH002', '2026-04-21', 32000000, 'KH03', 'Giao sau 18h'),
('DH003', '2026-04-22', 11500000, 'KH04', NULL),
('DH004', '2026-04-23', 1800000, 'KH01', 'Giao hỏa tốc'),
('DH005', '2026-04-25', 2500000, 'KH03', NULL); 

INSERT INTO Order_Detail (MaDh , MaSp , SoLuongMua , GiaBan ) VALUES 
('DH001', 'SP01', 1, 26000000),
('DH002', 'SP02', 1, 32000000),
('DH003', 'SP04', 1, 11500000),
('DH004', 'SP03', 1, 1800000),
('DH005', 'SP05', 1, 2500000);  

SET SQL_SAFE_UPDATES = 0 ; 
UPDATE Products 
SET DonGia = DonGia * 1.1 
WHERE NhaSanXuat = 'Apple'; 

SET SQL_SAFE_UPDATES = 1 ; 

DELETE FROM Customers 
WHERE Phone IS NULL ; 

SELECT * FROM Products 
WHERE DonGia BETWEEN 10000000 AND 20000000 ; 

SELECT * FROM Orders 
WHERE MaDh = 'DH001' ; 

SELECT MaDh , NgayDat FROM Orders  
WHERE MaKh IN (
	SELECT MaKh FROM Customers 
    WHERE DiaChi = 'TP. Hồ Chí Minh' 
) ; 