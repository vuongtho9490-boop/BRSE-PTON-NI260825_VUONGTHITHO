DROP DATABASE IF EXISTS DanhSachDangKy;
create database DanhSachDangKy;
use DanhSachDangKy;
create table courses(
course_id int primary key auto_increment,
course_name varchar (100),
course_code varchar(20) unique,
department varchar(100),
creation_date date
);
create table students(
student_id int primary key auto_increment,
full_name varchar(100)not null,
major varchar(100) not null,
phone_number varchar(15),
gpa decimal(3,2)
);
create table enrollments(
enrollment_id int primary key,
course_id int,
student_id int,
enroll_time datetime,
credits int,
status varchar(50),
foreign key (course_id) references courses(course_id),
foreign key (student_id) references students(student_id)
);
create table enrollment_details(
detail_id int primary key,
enrollment_id int,
attendance_check varchar(100) not null,
detail_date datetime,
foreign key (enrollment_id) references enrollments(enrollment_id)
);
create table academic_logs(
log_id int primary key auto_increment,
enrollment_id int,
student_id int,
log_time datetime,
note varchar(200),
foreign key (enrollment_id)references enrollments(enrollment_id),	
foreign key(student_id) references students(student_id)
);

insert into courses(course_name,course_code,department,creation_date) values
	(N'Lập trình Java', 'JAVA01', N'CNTT', '2023-12-03'),
    (N'Cấu trúc dữ liệu', 'DSA02', N'Khoa học máy tính', '1996-11-25'),
    (N'Cơ sở dữ liệu', 'SQL03', N'CNTT', '2001-07-08'),
    (N'Mạng máy tính', 'NET04', N'Truyền thông', '1998-01-19'),
    (N'Trí tuệ nhân tạo', 'AI05', N'Khoa học máy tính', '2000-09-30');

insert into students(full_name,major,phone_number,gpa) values
    (N'Nguyễn Văn Hải', N'Hệ thống TT', '0931112223', 3.8),
    (N'Trần Thu Hà', N'Kỹ thuật PM', '0932223334', 4.0),
    (N'Lê Quốc Tuấn', N'An toàn TT', '0933334445', 3.6),
    (N'Phạm Minh Châu', N'Dữ liệu lớn', '0934445556', 3.9),
    (N'Hoàng Gia Bảo', N'Kỹ thuật PM', '0935556667', 3.7);
insert into enrollments(enrollment_id,course_id,student_id,enroll_time,credits,status) values
    (7001, 1, 1, '2024-05-20 08:00:00', 3, 'Pending'),
    (7002, 2, 2, '2024-05-20 09:30:00', 4, 'Completed'),
    (7003, 3, 3, '2024-05-20 10:15:00', 3, 'Pending'),
    (7004, 4, 5, '2024-05-21 07:00:00', 3, 'Completed'),
    (7005, 5, 4, '2024-05-21 08:45:00', 4, 'Dropped');
insert into enrollment_details(detail_id,enrollment_id,attendance_check,detail_date) values
    (8001, 7002, N'Đủ điều kiện thi', '2024-05-20 10:00:00'),
    (8002, 7004, N'Vắng 1 buổi', '2024-05-21 08:00:00'),
    (8003, 7001, N'Đang học', '2024-05-20 09:00:00'),
    (8004, 7003, N'Nghỉ phép', '2024-05-20 11:00:00'),
    (8005, 7005, N'Không đi học', '2024-05-21 09:00:00');
insert into academic_logs(enrollment_id,student_id,log_time,note) values
    (7001, 1, '2024-05-20 09:05:00', N'Bắt đầu lớp học'),
    (7002, 2, '2024-05-20 10:05:00', N'Hoàn tất môn học'),
    (7003, 3, '2024-05-20 11:10:00', N'Đang sắp xếp lịch bù'),
    (7004, 5, '2024-05-21 08:10:00', N'Chờ phê duyệt điểm'),
    (7005, 4, '2024-05-21 09:05:00', N'Hủy do vắng quá số buổi');
 
update enrollments e
join courses c on e.course_id = c.course_id
set e.credits = e.credits + 1
where e.status = 'Completed'
and year(c.creation_date)< 2000;
delete from academic_logs where log_time < '2024-05-20 00:00:00';
select full_name,major,gpa from students where gpa > 3.8 or major = 'Kỹ thuật PM';
select course_name,course_code from courses where creation_date between '1998-01-01' and '2001-12-31'
and course_code like 'A%';
select enrollment_id,enroll_time,credit from enrollments
group by credits desc limit 2 offset 2;
select 
c.course_name,
s.full_name,
s.major,
e.credits,
e.enroll_time
from enrollments e	
join students s on e.student_id = s.student_id
join course c on e.course_id = c.course_id;
select student_id,full_name,gpa from students where gpa = (select max(gpa) from students);
create index idx_status_credits on enrollments(status,credits);
delimiter //
create trigger trg_after_update_enrollment_completed
after update on enrollments
for each row
begin 
if new.status = 'Completed' and old.status <> 'Completed' then
     insert into academic_logs (enrollment_id, student_id, note, log_time)
	 values (new.enrollment_id, new.student_id, 'Course completed', now());
    end if;
end //
delimiter ;


    

	