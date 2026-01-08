-- Tạo schema university
create schema university;

-- Tạo bảng trong schema university
create table university.students (
	student_id serial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	birth_date date,
	email varchar(100) not null unique
);

create table university.courses (
	course_id serial primary key,
	course_name varchar(100) not null,
	credits int
);

create table university.enrollments (
	enrollment_id serial primary key,
	student_id integer references university.students(student_id),
	course_id integer references university.courses(course_id),
	enroll_date date
);

-- Xem danh sách database
select datname from pg_database;

-- Xem danh sách schema
select schema_name from information_schema.schemata;

-- Xem cấu trúc bảng Students
select * from university.students;

-- Xem cấu trúc bảng Courses
select * from university.courses;

--Xem cấu trúc bảng Enrollments
select * from university.enrollments;