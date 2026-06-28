CREATE DATABASE FacultyTimetableDB;
USE FacultyTimetableDB;

-- MODULE 1 : DEPARTMENTS

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    hod_name VARCHAR(100) NOT NULL
);

INSERT INTO Departments (department_name, hod_name)
VALUES
('CSE','Dr. Kumar'),
('ECE','Dr. Ramesh'),
('EEE','Dr. Lakshmi'),
('MECH','Dr. Prasad'),
('CIVIL','Dr. Suresh');

-- MODULE 2 : FACULTY

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_name VARCHAR(100) NOT NULL,
    designation VARCHAR(50) NOT NULL,
    department_id INT NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15) UNIQUE,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

INSERT INTO Faculty
(faculty_name, designation, department_id, email, phone_number)
VALUES
('Dr. Saran','Assistant Professor',1,'saran@college.edu','9876543210'),
('Dr. Ravi','Associate Professor',1,'ravi@college.edu','9876543211'),
('Dr. Priya','Professor',2,'priya@college.edu','9876543212'),
('Dr. Kumar','Assistant Professor',3,'kumar@college.edu','9876543213'),
('Dr. Meena','Professor',4,'meena@college.edu','9876543214');

-- MODULE 3 : SUBJECTS

CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(100) NOT NULL,
    semester INT NOT NULL,
    credits INT NOT NULL CHECK (credits > 0),
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

INSERT INTO Subjects
(subject_name, semester, credits, department_id)
VALUES
('DBMS',5,4,1),
('Operating Systems',5,4,1),
('Computer Networks',6,3,1),
('Digital Electronics',4,4,2),
('Power Systems',6,4,3);

-- MODULE 4 : CLASSES

CREATE TABLE Classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    year INT NOT NULL,
    semester INT NOT NULL,
    section VARCHAR(10) NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

INSERT INTO Classes
(year, semester, section, department_id)
VALUES
(3,5,'A',1),
(3,5,'B',1),
(4,7,'A',1),
(2,4,'A',2),
(3,6,'A',3);

-- MODULE 5 : ROOMS

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_number VARCHAR(20) UNIQUE NOT NULL,
    capacity INT NOT NULL,
    room_type VARCHAR(50) NOT NULL
);

INSERT INTO Rooms
(room_number, capacity, room_type)
VALUES
('R101',60,'Theory Room'),
('R102',60,'Theory Room'),
('R103',50,'Theory Room'),
('LAB201',40,'Lab Room'),
('LAB202',35,'Lab Room');

-- MODULE 6 : TIME SLOTS

CREATE TABLE Time_Slots (
    slot_id INT PRIMARY KEY AUTO_INCREMENT,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL
);

INSERT INTO Time_Slots
(start_time, end_time)
VALUES
('09:00:00','10:00:00'),
('10:00:00','11:00:00'),
('11:00:00','12:00:00'),
('13:00:00','14:00:00'),
('14:00:00','15:00:00');

-- MODULE 7 : DAYS

CREATE TABLE Days (
    day_id INT PRIMARY KEY AUTO_INCREMENT,
    day_name VARCHAR(20) UNIQUE NOT NULL
);

INSERT INTO Days (day_name)
VALUES
('Monday'),
('Tuesday'),
('Wednesday'),
('Thursday'),
('Friday'),
('Saturday');

-- MODULE 8 : FACULTY SUBJECT ALLOCATION

CREATE TABLE Faculty_Subjects (
    allocation_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_id INT NOT NULL,
    subject_id INT NOT NULL,
    FOREIGN KEY (faculty_id)
    REFERENCES Faculty(faculty_id),
    FOREIGN KEY (subject_id)
    REFERENCES Subjects(subject_id)
);

INSERT INTO Faculty_Subjects
(faculty_id, subject_id)
VALUES
(1,1),
(2,2),
(1,3),
(3,4),
(4,5);

-- MODULE 9 : TIMETABLE

CREATE TABLE Timetable (
    timetable_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_id INT NOT NULL,
    subject_id INT NOT NULL,
    class_id INT NOT NULL,
    room_id INT NOT NULL,
    day_id INT NOT NULL,
    slot_id INT NOT NULL,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id),
    FOREIGN KEY (class_id) REFERENCES Classes(class_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    FOREIGN KEY (day_id) REFERENCES Days(day_id),
    FOREIGN KEY (slot_id) REFERENCES Time_Slots(slot_id)
);

INSERT INTO Timetable
(faculty_id, subject_id, class_id, room_id, day_id, slot_id)
VALUES
(1,1,1,1,1,1),
(2,2,2,2,1,2),
(1,3,3,3,2,1),
(3,4,4,1,3,2),
(4,5,5,2,4,3);

-- MODULE 10 : FACULTY WORKLOAD

CREATE TABLE Faculty_Workload (
    workload_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_id INT NOT NULL,
    semester INT NOT NULL,
    total_hours INT DEFAULT 0,
    FOREIGN KEY (faculty_id)
    REFERENCES Faculty(faculty_id)
);

INSERT INTO Faculty_Workload
(faculty_id, semester, total_hours)
VALUES
(1,5,18),
(2,5,16),
(3,4,14),
(4,6,15),
(5,7,12);

-- MODULE 11 : ATTENDANCE HOURS

CREATE TABLE Attendance_Hours (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_id INT NOT NULL,
    subject_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    hours_taken INT NOT NULL,
    FOREIGN KEY (faculty_id)
    REFERENCES Faculty(faculty_id),
    FOREIGN KEY (subject_id)
    REFERENCES Subjects(subject_id)
);

INSERT INTO Attendance_Hours
(faculty_id, subject_id, attendance_date, hours_taken)
VALUES
(1,1,'2026-06-20',2),
(2,2,'2026-06-20',1),
(3,4,'2026-06-20',2),
(4,5,'2026-06-20',3),
(1,3,'2026-06-21',1);

-- MODULE 12 : NOTIFICATIONS

CREATE TABLE Notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_id INT NOT NULL,
    message TEXT NOT NULL,
    notification_date DATE,
    FOREIGN KEY (faculty_id)
    REFERENCES Faculty(faculty_id)
);

INSERT INTO Notifications
(faculty_id, message, notification_date)
VALUES
(1,'DBMS class shifted to Room R102','2026-06-20'),
(2,'OS class cancelled today','2026-06-20'),
(3,'Extra class scheduled on Friday','2026-06-21'),
(4,'Lab session moved to LAB202','2026-06-21'),
(5,'Faculty meeting at 3 PM','2026-06-21');

-- REPORT QUERIES

SELECT * FROM Departments;

SELECT * FROM Faculty;

SELECT * FROM Subjects;

SELECT * FROM Classes;

SELECT * FROM Rooms;

SELECT * FROM Time_Slots;

SELECT * FROM Days;

SELECT * FROM Faculty_Subjects;

SELECT * FROM Timetable;

SELECT * FROM Faculty_Workload;

SELECT * FROM Attendance_Hours;

SELECT * FROM Notifications;

SELECT f.faculty_name,
       s.subject_name
FROM Faculty f
JOIN Faculty_Subjects fs
ON f.faculty_id = fs.faculty_id
JOIN Subjects s
ON fs.subject_id = s.subject_id;

SELECT f.faculty_name,
       fw.total_hours
FROM Faculty f
JOIN Faculty_Workload fw
ON f.faculty_id = fw.faculty_id;

SELECT f.faculty_name,
       s.subject_name,
       d.day_name,
       ts.start_time,
       ts.end_time,
       r.room_number
FROM Timetable t
JOIN Faculty f ON t.faculty_id=f.faculty_id
JOIN Subjects s ON t.subject_id=s.subject_id
JOIN Days d ON t.day_id=d.day_id
JOIN Time_Slots ts ON t.slot_id=ts.slot_id
JOIN Rooms r ON t.room_id=r.room_id;

SELECT department_name,
       hod_name
FROM Departments
ORDER BY department_name;

SELECT faculty_name,
       designation
FROM Faculty
ORDER BY faculty_name;

SELECT subject_name,
       semester
FROM Subjects
ORDER BY semester;

SELECT room_number,
       capacity
FROM Rooms
ORDER BY capacity DESC;
