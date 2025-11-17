-- Câu 5 session 6
create table Sach(
MaSach int primary key auto_increment,
TenSach VARCHAR(200) not null,
NamXuatBan INT,
MaTacGia INT, 
foreign key (MaTacGia) references TacGia(MaTacGia)
);
insert into Sach(TenSach, NamXuatBan, MaTacGia) values
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);
select * from sach;
-- Câu 6 session 6
select * from Sach
where NamXuatBan >= 1990 and NamXuatBan <= 2000;
select * from Sach
where TenSach = 'Harry Potter và Hòn đá Phù thủy' or TenSach = 'Harry Potter và Phòng chứa Bí mật';
select * from Sach
where MaTacGia = 1 and NamXuatBan > 2000;
-- Câu 7 session 6
select * from Sach
order by NamXuatBan desc;
select * from DocGia
order by TenDocGia asc;
create table PhieuMuon(
MaPhieuMuon INT primary key auto_increment,
NgayMuon DATE,
NgayTra DATE NULL,
MaDocGia INT, foreign key (MaDocGia) references DocGia(MaDocGia),
MaSach INT, foreign key (MaSach) references Sach(MaSach)
);
-- Câu 8 session 6
alter table Sach
add column TrangThai varchar(50);
update Sach set TrangThai = 'Còn hàng'
where NamXuatBan < 2000;
update Sach set TrangThai = 'Mới nhập'
where NamXuatBan > 2000;
select * from sach;
-- Câu 9 session 6
insert into PhieuMuon(MaDocGia, MaSach, NgayMuon, NgayTra) values
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');
-- Câu 10 session 6
select * from phieumuon;
select * from PhieuMuon
where MaDocGia = 1;
select * from PhieuMuon
where NgayTra is null;
select * from PhieuMuon
where MaDocGia = 1 and NgayTra is null;
delete from PhieuMuon
where MaDocGia = 1;
delete from DocGia
where MaDocGia = 1;