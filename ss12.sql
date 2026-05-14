CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');
-- Tạo View ViewStudentBasic hiển thị: StudentID, FullName, và DeptName. Sau đó viết lệnh truy vấn toàn bộ dữ liệu từ View này.
CREATE VIEW ViewStudentBasic AS
SELECT Student.StudentID, Student.FullName, Department.DeptName
FROM Student
JOIN Department ON Student.DeptID = Department.DeptID;
-- Truy vấn toàn bộ dữ liệu từ View
SELECT * FROM ViewStudentBasic; 
-- tạo index 
CREATE INDEX idxFullName ON Student(FullName);
-- Viết Stored Procedure GetStudentsIT (không có tham số).
DELIMITER //
CREATE PROCEDURE GetStudentsIT()
BEGIN
    SELECT Student.StudentID, Student.FullName, Department.DeptName
    FROM Student
    JOIN Department ON Student.DeptID = Department.DeptID
    WHERE Department.DeptName = 'Information Technology';
END //
DELIMITER ;
-- Gọi procedure
CALL GetStudentsIT();
-- Tạo View ViewStudentCountByDept hiển thị: DeptName, TotalStudents (số lượng sinh viên của mỗi khoa).
CREATE VIEW ViewStudentCountByDept AS
SELECT Department.DeptName, COUNT(Student.StudentID) AS TotalStudents
FROM Department
LEFT JOIN Student ON Department.DeptID = Student.DeptID
GROUP BY Department.DeptName;
-- truy vấn khoa nhiều sinh viên nhất 
SELECT * FROM ViewStudentCountByDept
ORDER BY TotalStudents DESC
LIMIT 1;
-- Viết Stored Procedure GetTopScoreStudent với tham số: IN varCourseID VARCHAR(6).

DELIMITER //
CREATE PROCEDURE GetTopScoreStudent(IN varCourseID VARCHAR(6))
BEGIN
    SELECT Student.StudentID, Student.FullName, Enrollment.Score
    FROM Enrollment
    JOIN Student ON Enrollment.StudentID = Student.StudentID
    WHERE Enrollment.CourseID = varCourseID
    ORDER BY Enrollment.Score DESC
    LIMIT 1;
END //
DELIMITER ;
-- Gọi thủ tục trên để tìm sinh viên có điểm cao nhất môn "Database Systems" (C00001).
CALL GetTopScoreStudent('C00001');




