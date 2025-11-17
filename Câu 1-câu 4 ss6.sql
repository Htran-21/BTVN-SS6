-- Câu 1 session 6
create database QuanLyThuVien;
use QuanLyThuVien;
create table TacGia(
	MaTacGia int primary key auto_increment,
	TenTacGia VARCHAR(100) not null,
	QuocTich VARCHAR(50)
);
create table DocGia(
	MaDocGia int primary key auto_increment,
	TenDocGia VARCHAR(100) not null,
	DiaChi VARCHAR(255),
	SoDienThoai VARCHAR(15) unique
);
-- Câu 2 session 6
INSERT INTO TacGia (TenTacGia, QuocTich) values
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
select * from TacGia;
INSERT INTO DocGia (TenDocGia, DiaChi, SoDienThoai) values
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
select * from DocGia;
-- Câu 3 session 6
select * from TacGia
where QuocTich = 'Việt Nam';
select * from DocGia
where DiaChi like '%Hà Nội';
select TenDocGia, SoDienThoai from DocGia;
-- Câu 4 session 6
update DocGia
set Diachi = '200 Đường XYZ, TP. Thủ Đức'
where TenDocGia = 'Trần Thị B' and MaDocGia = 2;
delete from TacGia where MaTacGia = 3;