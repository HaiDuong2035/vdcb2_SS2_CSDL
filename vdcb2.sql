-- Thiếu `NOT NULL` (email): Cho phép email rỗng → hệ thống gửi mail bị crash

-- Thiếu `UNIQUE` (email): Có thể trùng email → gửi spam / lỗi logic

-- Thiếu `CHECK` (age ≥ 0): Cho phép tuổi âm (vd: -5) → dữ liệu sai

-- Thiếu `CHECK` định dạng email: Email rác, sai format → gửi thất bại

-- Thiếu `NOT NULL` (fullname): Khách hàng không có tên → dữ liệu không hợp lệ
create database vdcb2;
use vdcb2;
create table customers (
	customerID int primary key,
    fullname varchar(100),
    email varchar(100),
    age int
);
alter table customers
modify fullname varchar(100) not null,
modify email varchar(100) not null unique,
modify age int check(age > 0);