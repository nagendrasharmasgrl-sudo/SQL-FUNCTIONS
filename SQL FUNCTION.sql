CREATE DATABASE pwskills;
USE pwskills;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(50),
    score INT,
    attendance INT,
    join_date DATE,
    city VARCHAR(50)
);

INSERT INTO students VALUES
(1, 'Amit', 'Data Science', 85, 90, '2023-06-15', 'Mumbai'),
(2, 'Priya', 'Data Science', 92, 95, '2023-07-10', 'Delhi'),
(3, 'Rahul', 'Web Dev', 78, 85, '2023-05-20', 'Mumbai'),
(4, 'Sneha', 'Web Dev', 88, 80, '2023-08-01', 'Kolkata'),
(5, 'Vikas', 'AI', 95, 92, '2023-04-12', 'Chennai'),
(6, 'Neha', 'AI', 70, 75, '2023-09-18', 'Mumbai'),
(7, 'Arjun', 'Data Science', 82, 88, '2023-03-25', 'Delhi'),
(8, 'Kavya', 'Web Dev', 90, 93, '2023-02-14', 'Pune');

## Question 1: Create a ranking of students based on score (highest first)
SELECT 
    name,
    score,
    RANK() OVER (ORDER BY score DESC) AS rank_position
FROM students;

## Question 2: Show each student's score and the previous student’s score (based on score order)
SELECT 
    name,
    score,
    LAG(score) OVER (ORDER BY score DESC) AS previous_score
FROM students;

## Question 3: Convert all student names to uppercase and extract the month name from join_date
SELECT 
    UPPER(name) AS upper_name,
    MONTHNAME(join_date) AS join_month
FROM students;

## Question 4: Show each student's name and the next student’s attendance (ordered by attendance)
SELECT 
    name,
    attendance,
    LEAD(attendance) OVER (ORDER BY attendance DESC) AS next_attendance
FROM students;

## Question 5: Assign students into 4 performance groups using NTILE()
SELECT 
    name,
    score,
    NTILE(4) OVER (ORDER BY score DESC) AS performance_group
FROM students;

## Question 6: For each course, assign a row number based on attendance (highest first)
SELECT 
    name,
    course,
    attendance,
    ROW_NUMBER() OVER (PARTITION BY course ORDER BY attendance DESC) AS row_num
FROM students;

## Question 7: Calculate the number of days each student has been enrolled (Assume current date = '2025-01-01')
SELECT 
    name,
    join_date,
    DATEDIFF('2025-01-01', join_date) AS days_enrolled
FROM students;

## Question 8: Format join_date as “Month Year” (e.g., “June 2023”)
SELECT 
    name,
    DATE_FORMAT(join_date, '%M %Y') AS formatted_date
FROM students;

## Question 9: Replace the city ‘Mumbai’ with ‘MUM’ for display purposes
SELECT 
    name,
    CASE 
        WHEN city = 'Mumbai' THEN 'MUM'
        ELSE city
    END AS city_display
FROM students;

## Question 10: For each course, find the highest score using FIRST_VALUE()
SELECT 
    name,
    course,
    score,
    FIRST_VALUE(score) OVER (
        PARTITION BY course 
        ORDER BY score DESC
    ) AS highest_score_in_course
FROM students;
