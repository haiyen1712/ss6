create database QuanLyThuVien;
USE QuanLyThuVien;
CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY AUTO_INCREMENT,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);
CREATE TABLE DocGia (
    MaDocGia INT PRIMARY KEY AUTO_INCREMENT,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15) UNIQUE
);


Bài 2
CREATE DATABASE QuanLyThuVien;
USE QuanLyThuVien;
 Create TABLE TacGia (
    MaTacGia INT AUTO_INCREMENT PRIMARY KEY,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);
CREATE TABLE DocGia (
    MaDocGia INT AUTO_INCREMENT PRIMARY KEY,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SDT VARCHAR(20)
);
INSERT INTO TacGia (TenTacGia, QuocTich)
VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
INSERT INTO DocGia (TenDocGia, DiaChi, SDT)
VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');


bài 3
 -- 1. Lấy danh sách tất cả các tác giả có quốc tịch "Việt Nam"
SELECT *
FROM TacGia
WHERE QuocTich = 'Việt Nam';

-- 2. Lấy danh sách các độc giả có địa chỉ ở "Hà Nội"
SELECT *
FROM DocGia
WHERE DiaChi LIKE '%Hà Nội%';

-- 3. Hiển thị TenDocGia và SDT của tất cả độc giả
SELECT TenDocGia, SDT
FROM DocGia;


bài 4
-- 1. Cập nhật địa chỉ cho độc giả Trần Thị B (MaDocGia = 2)
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

-- 2. Xóa tác giả Haruki Murakami (MaTacGia = 3)
DELETE FROM TacGia
WHERE MaTacGia = 3;

bài 5
--  Tạo bảng Sach với khóa ngoại
CREATE TABLE Sach (
    MaSach INT AUTO_INCREMENT PRIMARY KEY,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);

--  Chèn dữ liệu vào bảng TacGia
INSERT INTO TacGia (TenTacGia, QuocTich)
VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');

--  Chèn dữ liệu vào bảng DocGia
INSERT INTO DocGia (TenDocGia, DiaChi, SDT)
VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

-- Chèn dữ liệu vào bảng Sach
INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia)
VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

--  Truy vấn SELECT
-- a) Tác giả Việt Nam
SELECT * FROM TacGia WHERE QuocTich = 'Việt Nam';

-- b) Độc giả ở Hà Nội
SELECT * FROM DocGia WHERE DiaChi LIKE '%Hà Nội%';

-- c) Hiển thị tên và số điện thoại của tất cả độc giả
SELECT TenDocGia, SDT FROM DocGia;

--  Cập nhật địa chỉ cho độc giả Trần Thị B (MaDocGia = 2)
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

-- Xóa tác giả Haruki Murakami (MaTacGia = 3)
DELETE FROM TacGia
WHERE MaTacGia = 3;






