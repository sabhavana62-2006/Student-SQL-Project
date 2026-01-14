CREATE TABLE students(
  student_id INT,
  name VARCHAR(50),
  city VARCHAR(50),
  marks INT
  );
INSERT INTO students VALUES
(1,'Anu','Chennai',85),
(2,'Bala','Chennai',72),
(3,'Charan','Bangalore',90),
(4,'Divya','Bangalore',65),
(5,'Esha','Madurai',78),
(6,'Farhan','Madurai',88);
-- 1. City wise average marks
SELECT city, AVG(marks) AS avg_marks
FROM students
GROUP BY city;

-- 2. City wise highest marks
SELECT city, MAX(marks) AS highest_marks
FROM students
GROUP BY city;

-- 3. Cities with average marks > 75
SELECT city, AVG(marks) AS avg_marks
FROM students
GROUP BY city
HAVING AVG(marks) > 75;
