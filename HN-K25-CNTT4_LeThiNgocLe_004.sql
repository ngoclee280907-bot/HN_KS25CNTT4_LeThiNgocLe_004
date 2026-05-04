create database csdl;
use csdl;

create table Majors (
	major_id varchar(5) primary key,
    major_name varchar(100) not null unique,
    department varchar(100) not null,
    duration_years int not null,
    tuition_fee decimal(15, 2) not null,
    statuss varchar(20) not null
);

create table Candidates (
	candidate_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    hometown varchar(100) not null,
    birth_year int 
);

create table Applications (
	app_id int primary key auto_increment,
    candidate_id varchar(5) not null,
    major_id varchar(5) not null,
    apply_date date not null,
    priority_score decimal(4, 2),
    foreign key(candidate_id) references Candidates(candidate_id),
    foreign key(major_id) references Majors(major_id)
);

create table Admissions (
	admission_id int primary key auto_increment,
    app_id int not null,
    total_score decimal(4, 2) not null,
    result varchar(50) not null,
    foreign key(app_id) references Applications(app_id)
);

insert into Majors (major_id, major_name, department, duration_years, tuition_fee, statuss) 
values ('M01', 'Công nghệ thông tin', 'CNTT', 4, 30000000.00, 'Active'), 
('M02', 'Quản trị kinh doanh', 'Kinh tế', 4, 25000000.00, 'Active'), 
('M03', 'Ngôn ngữ Anh', 'Ngoại ngữ', 4, 22000000.00, 'Full'), 
('M04', 'Kỹ thuật ô tô', 'Cơ khí', 5, 28000000.00, 'Active'),
('M05', 'Trí tuệ nhân tạo', 'CNTT', 4, 45000000.00, 'Active');

insert into Candidates (candidate_id, full_name, email, phone, hometown, birth_year)
values ('C01', 'Nguyễn Phan Anh', 'anh.np@gmail.com', '0912345678', 'Hà Nội', 2006), 
('C02', 'Trần Thị Mai', 'mai.tt@gmail.com', '0987654321', 'Đà Nẵng', 2006), 
('C03', 'Nguyễn Minh Khôi', 'khoi.nm@gmail.com', '0944556677', 'Hải Phòng', 2005), 
('C04', 'Lê Bảo Châu', 'chau.lb@gmail.com', '0966112233', 'TP HCM', 2006), 
('C05', 'Ngô Quang Đăng', 'dang.nq@gmail.com', '0977889900', 'Cần Thơ', 2006);

insert into Applications (app_id, candidate_id, major_id, apply_date, priority_score)
values (1, 'C01', 'M01', '2025-11-10', 0.50), 
(2, 'C03', 'M05', '2025-11-12', 0.00), 
(3, 'C05', 'M01', '2025-11-15', 1.00), 
(4, 'C02', 'M02', '2025-12-01', 0.00), 
(5, 'C01', 'M05', '2025-12-05', 0.50),
(6, 'C04', 'M03', '2025-12-10', 0.00);

insert into Admissions (admission_id, app_id, total_score, result)
values (1, 1, 27.50, 'Admitted'),
(2, 2, 24.00, 'Pending'),
(3, 3, 29.00, 'Admitted');

-- cap nhat hometown
update Candidates
set hometown = 'Quảng Nam'
where candidate_id = 'C02';

-- giam hoc phi
update Majors
set tuition_fee = tuition_fee * 0.9
where department = 'Ngoại ngữ';

-- xoa cac ket qua xet tuyen
delete from Admissions
where result = 'Rejected';

-- cap nhat status
update Majors
set statuss = 'Full'
where tuition_fee > 40000000;

-- cap nhat priority_score
update Applications
set priority_score = 0
where priority_score is null
and apply_date between '2025-11-01' and '2025-11-30';

-- liet ke cac nganh hoc co hoc phi tu 20tr den 30tr
select *
from Majors
where tuition_fee between 20000000 and 30000000;

-- lay full name vs email cua thi sinh ho nguyen
select full_name, email
from Candidates
where full_name like 'Nguyễn%';

-- hien thi major name, department, sap xep giam dan
select major_name, department
from Majors
order by tuition_fee desc;

-- lay ra 3 thi sinh co nam sinh nho nhat
select *
from Candidates
order by birth_year asc
limit 3;

-- hien thi danh sach ho so dang ki 
select *
from Applications
where apply_date between '2025-11-01' and '2025-11-30';

-- tim nganh hoc co ten bat dau va ket thuc
select *
from Majors
where major_name like 'Công nghệ%'
or major_name like '%Anh';

-- lay thong tin ho so co uu diem 0,25 den 0,75
select *
from Applications
where priority_score between 0.25 and 0.75;

-- sap xep thi sinh theo que tu a-z
select *
from Candidates
order by hometown asc;

-- hien thi app_id,full_name, major_name, apply_date cua thi sinh Ha Noi
select a.app_id, c.full_name, m.major_name, a.apply_date
from Applications a
join Candidates c on a.candidate_id = c.candidate_id
join Majors m on a.major_id = m.major_id
where c.hometown = 'Hà Nội';

-- thong ke moi khoa co so nganh dao tao
select department, count(*) as total_majors
from Majors
group by department;

-- liet ke ten nganh hoc va tong ho so
select m.major_name, count(a.app_id) as total_applications
from Majors m
left join Applications a on m.major_id = a.major_id
group by m.major_id, m.major_name;

-- tim cac nganh chua co nguoi dang ki
select m.*
from Majors m
left join Applications a on m.major_id = a.major_id
where a.app_id is null;











