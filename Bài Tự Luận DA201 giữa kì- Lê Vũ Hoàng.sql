-- Phàn I: Thiết kế và khởi tạo CSDL
-- Tạo CSDL:
create database quanlyphonggym;
use quanlyphonggym;

-- Tạo bảng:

-- 1. Bảng hội viên:
create table hoi_vien (
	ma_hv varchar(10) primary key,
    ho_ten varchar(100) not null,
    ngay_sinh date,
    gioi_tinh enum('Nam', 'Nu') default 'Nam',
    so_dien_thoai varchar(15) unique
);

-- 2.Bảng Lớp Học:
create table lop_hoc (
	ma_lop varchar(10) primary key,
    ten_lop varchar(100) not null,
    lich_hoc varchar(100),
    hoc_phi decimal(10,2)
);

-- 3.Bảng Đăng Ký:
create table dang_ky (
	ma_hv varchar(10),
    ma_lop varchar(10),
    ngay_dang_ky date,
    trang_thai enum('DaThanhToan', 'ChuaThanhToan') default 'ChuaThanhToan',
    primary key (ma_hv, ma_lop),
    -- Khóa Ngoại:
    foreign key (ma_hv) references hoi_vien(ma_hv),
    foreign key (ma_lop) references lop_hoc(ma_lop)
);


-- Phần II: Thao tác dữ liệu:
-- chèn dữ liệu:

insert into hoi_vien (ma_hv, ho_ten, ngay_sinh, gioi_tinh, so_dien_thoai) values
('HV01', 'Nguyen Van A', '1995-01-10', 'Nam', '0901111111'),
('HV02', 'Tran Thi B', '1998-05-20', 'Nu', '0902222222'),
('HV03', 'Le Van C', '1992-08-15', 'Nam', '0903333333'),
('HV04', 'Pham Thi D', '2000-12-01', 'Nu', '0904444444'),
('HV05', 'Hoang Van E', '1996-03-30', 'Nam', '0905555555');

insert into lop_hoc (ma_lop, ten_lop, lich_hoc, hoc_phi) values 
('L01', 'Yoga Co Ban', '2-4-6 18h', 500000),
('L02', 'Boxing Pro', '3-5-7 19h', 1000000),
('L03', 'Cardio Hiem', 'CN 09h', 200000);

insert into dang_ky (ma_hv, ma_lop, ngay_dang_ky, trang_thai) values
('HV01', 'L01', '2023-10-01', 'DaThanhToan'),
('HV01', 'L02', '2023-10-05', 'ChuaThanhToan'),
('HV02', 'L01', '2023-10-02', 'DaThanhToan'),
('HV03', 'L02', '2023-10-10', 'DaThanhToan'),
('HV03', 'L03', '2023-10-12', 'DaThanhToan'),
('HV04', 'L01', '2023-10-15', 'ChuaThanhToan'),
('HV05', 'L02', '2023-10-20', 'DaThanhToan');

--  Cập nhật dữ liệu:
-- 1 Cập nhật lịch học của lớp 'L03' thành 'T7-CN 08h'
update lop_hoc
set lich_hoc = 'T7-CN 08h'
where ma_lop = 'L03';

-- 2 Đổi trạng thái của HV 'HV01' ở lớp 'L02' thành 'DaThanhToan'
update dang_ky
set trang_thai = 'DaThanhToan'
where ma_hv = 'HV01' and ma_lop = 'L02';

-- 3 Hủy đăng ký của hội viên 'HV04' tại lớp 'L01'
delete from dang_ky
where ma_hv = 'HV04' and ma_lop = 'L01';


-- Phần III:
-- Truy Vấn Cơ Bản:
-- Lấy danh sách các hội viên (MaHV, HoTen, SoDienThoai) là 'Nu'.
select ma_hv, ho_ten, so_dien_thoai
from hoi_vien
where gioi_tinh = 'Nu';

-- Lấy danh sách các lớp học (MaLop, TenLop, HocPhi) có học phí trên 400000.
select ma_lop, ten_lop, hoc_phi
from lop_hoc
where hoc_phi > 400000;

-- Lấy danh sách đăng ký (MaHV, MaLop, NgayDangKy) có trạng thái là 'ChuaThanhToan'.
select ma_hv, ma_lop, ngay_dang_ky
from dang_ky
where trang_thai = 'ChuaThanhToan';

-- Tìm các hội viên có HoTen chứa chữ "Van".
select ma_hv, ho_ten
from hoi_vien
where ho_ten = 'Van';

-- Lấy danh sách các lớp học, sắp xếp theo HocPhi giảm dần
select ma_lop, ten_lop, hoc_phi
from lop_hoc
order by hoc_phi desc;

-- Lấy ra thông tin của 3 hội viên đăng ký sớm nhất trong bảng DangKy
select dk.ma_hv, hv.ho_ten, dk.ngay_dang_ky
from dang_ky as dk
join hoi_vien as hv on hv.ma_hv = dk.ma_hv
order by dk.ngay_dang_ky asc
limit 3;

-- Truy Vấn Nâng Cao:
-- 1 Thống kê số lượng hội viên đăng ký theo từng lớp học
-- Hiển thị: MaLop, SoLuongHoiVien
select ma_lop, count(*) as so_luong_hoi_vien
from dang_ky
group by ma_lop
order by ma_lop;

-- 2 Đếm số lượng hội viên theo từng giới tính trong bảng HoiVien
select gioi_tinh, count(*) as so_luong
from hoi_vien
group by gioi_tinh;

-- 3 Tìm những hội viên đã đăng ký từ 2 lớp học trở lên
select ma_hv
from dang_ky
group by ma_hv
having count(*) >= 2
order by ma_hv;