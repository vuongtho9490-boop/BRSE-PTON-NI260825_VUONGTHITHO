create database QuanLyHocVu;
use QuanLyHocVu;
create table courses(
course_id int primary key auto_increment,
course_name varchar(100) not null,
course_code varchar(20) not null unique,
department varchar(100) not null,
creation_date date 
);
create table students(
student_id int primary key auto_increment,
full_name varchar(100) not null,
major varchar(100) not null,
phone_number varchar(15) not null unique,
gpa decimal(3,1) default 4.0 check (gpa >=0.0 and gpa<=4.0)
);
create table enrollments(
enrollment_id int primary key auto_increment,
course_id int,
student_id int,
enroll_time datetime not null,
credits int check (credits>0),
status varchar(50) default 'Pending' check (status in ('Pending','Completed','Dropped')),
foreign key(course_id)references courses(course_id),
foreign key(student_id)references students(student_id)
);
create table enrollment_details(
detail_id int primary key auto_increment,
enrollment_id int,
attendance_check varchar(150) not null,
detail_date datetime default current_timestamp,
foreign key (enrollment_id)references enrollments(enrollment_id)
);
create table academic_logs(
log_id int primary key auto_increment,
enrollment_id int,
foreign key (enrollment_id) references enrollments(enrollment_id)
);
alter table academic_logs
add column student_id int,
add column log_time datetime not null,
add column note text,
add foreign key (student_id) references students(student_id);
