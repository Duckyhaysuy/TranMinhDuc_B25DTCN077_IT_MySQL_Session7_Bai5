CREATE DATABASE system_student;
USE system_student;


CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(255),
    price DECIMAL(10, 2)
);

INSERT INTO Courses (course_id, title, price) VALUES
(1, 'Lập trình Python', 500000),
(2, 'Phân tích dữ liệu', 1000000),
(3, 'Thiết kế đồ họa', 800000),
(4, 'Marketing Online', 500000);

SELECT title, price, price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;