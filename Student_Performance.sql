-- Project 7: Student Performance and Academic Analytics
-- MySQL 8.0+. Run this entire file in a fresh Workbench SQL tab.

CREATE DATABASE IF NOT EXISTS student_performance_analytics;
USE student_performance_analytics;

CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(120) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_course_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    admission_date DATE NOT NULL,
    CONSTRAINT fk_student_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE IF NOT EXISTS faculty (
    faculty_id INT PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_faculty_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE IF NOT EXISTS subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(120) NOT NULL,
    course_id INT NOT NULL,
    faculty_id INT NOT NULL,
    CONSTRAINT fk_subject_course FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT fk_subject_faculty FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester INT NOT NULL,
    academic_year VARCHAR(9) NOT NULL,
    UNIQUE KEY uq_student_course_term(student_id,course_id,semester,academic_year),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
CREATE TABLE IF NOT EXISTS exams (
    exam_id INT PRIMARY KEY,
    subject_id INT NOT NULL,
    semester INT NOT NULL,
    exam_type VARCHAR(30) NOT NULL,
    exam_date DATE NOT NULL,
    max_marks DECIMAL(6,2) NOT NULL,
    pass_marks DECIMAL(6,2) NOT NULL,
    CONSTRAINT fk_exam_subject FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);
CREATE TABLE IF NOT EXISTS marks (
    mark_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    exam_id INT NOT NULL,
    marks_obtained DECIMAL(6,2) NOT NULL,
    UNIQUE KEY uq_student_exam(student_id,exam_id),
    CONSTRAINT fk_marks_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_marks_exam FOREIGN KEY (exam_id) REFERENCES exams(exam_id)
);
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    class_date DATE NOT NULL,
    status VARCHAR(12) NOT NULL,
    CONSTRAINT fk_attendance_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_attendance_subject FOREIGN KEY (subject_id) REFERENCES subjects(subject_id),
    CHECK (status IN ('Present','Absent','Late'))
);

INSERT INTO departments VALUES (1,'Computer Science'),(2,'Business Administration')
ON DUPLICATE KEY UPDATE department_name=VALUES(department_name);
INSERT INTO courses VALUES (10,'BSc Computer Science',1),(20,'BBA',2)
ON DUPLICATE KEY UPDATE course_name=VALUES(course_name),department_id=VALUES(department_id);
INSERT INTO students VALUES
(1,'Aarav Shah',1,'2025-08-01'),(2,'Diya Rao',1,'2025-08-01'),
(3,'Kabir Khan',1,'2025-08-01'),(4,'Mira Das',2,'2025-08-01'),
(5,'Rehan Ali',2,'2025-08-01'),(6,'Tara Patel',2,'2025-08-01')
ON DUPLICATE KEY UPDATE student_name=VALUES(student_name),department_id=VALUES(department_id);
INSERT INTO faculty VALUES (31,'Dr. Iyer',1),(32,'Prof. Sen',1),(41,'Dr. Bose',2),(42,'Prof. Jain',2)
ON DUPLICATE KEY UPDATE faculty_name=VALUES(faculty_name),department_id=VALUES(department_id);
INSERT INTO subjects VALUES
(101,'Database Systems',10,31),(102,'Statistics',10,32),
(201,'Accounting',20,41),(202,'Marketing',20,42)
ON DUPLICATE KEY UPDATE subject_name=VALUES(subject_name),course_id=VALUES(course_id),faculty_id=VALUES(faculty_id);
INSERT INTO enrollments VALUES
(1,1,10,1,'2026-2027'),(2,2,10,1,'2026-2027'),(3,3,10,1,'2026-2027'),
(4,4,20,1,'2026-2027'),(5,5,20,1,'2026-2027'),(6,6,20,1,'2026-2027')
ON DUPLICATE KEY UPDATE course_id=VALUES(course_id);
INSERT INTO exams VALUES
(1001,101,1,'Midterm','2026-09-15',100,40),(1002,101,1,'Final','2026-11-20',100,40),
(1003,102,1,'Midterm','2026-09-16',100,40),(1004,102,1,'Final','2026-11-21',100,40),
(1005,201,1,'Midterm','2026-09-17',100,40),(1006,201,1,'Final','2026-11-22',100,40),
(1007,202,1,'Midterm','2026-09-18',100,40),(1008,202,1,'Final','2026-11-23',100,40)
ON DUPLICATE KEY UPDATE exam_date=VALUES(exam_date),max_marks=VALUES(max_marks),pass_marks=VALUES(pass_marks);
INSERT INTO marks VALUES
(1,1,1001,78),(2,1,1002,88),(3,1,1003,70),(4,1,1004,74),
(5,2,1001,91),(6,2,1002,95),(7,2,1003,85),(8,2,1004,89),
(9,3,1001,52),(10,3,1002,61),(11,3,1003,38),(12,3,1004,49),
(13,4,1005,83),(14,4,1006,90),(15,4,1007,76),(16,4,1008,82),
(17,5,1005,67),(18,5,1006,72),(19,5,1007,88),(20,5,1008,91),
(21,6,1005,39),(22,6,1006,47),(23,6,1007,55),(24,6,1008,63)
ON DUPLICATE KEY UPDATE marks_obtained=VALUES(marks_obtained);
INSERT INTO attendance VALUES
(1,1,101,'2026-09-01','Present'),(2,1,101,'2026-09-08','Present'),(3,1,101,'2026-09-15','Absent'),
(4,2,101,'2026-09-01','Present'),(5,2,101,'2026-09-08','Absent'),(6,2,101,'2026-09-15','Present'),
(7,3,101,'2026-09-01','Absent'),(8,3,101,'2026-09-08','Absent'),(9,3,101,'2026-09-15','Present'),
(10,4,201,'2026-09-02','Present'),(11,4,201,'2026-09-09','Present'),(12,4,201,'2026-09-16','Present'),
(13,5,201,'2026-09-02','Present'),(14,5,201,'2026-09-09','Absent'),(15,5,201,'2026-09-16','Late'),
(16,6,201,'2026-09-02','Absent'),(17,6,201,'2026-09-09','Absent'),(18,6,201,'2026-09-16','Absent'),
(19,1,102,'2026-10-01','Present'),(20,1,102,'2026-10-08','Present'),(21,1,102,'2026-10-15','Present'),
(22,2,102,'2026-10-01','Present'),(23,2,102,'2026-10-08','Present'),(24,2,102,'2026-10-15','Absent'),
(25,3,102,'2026-10-01','Absent'),(26,3,102,'2026-10-08','Present'),(27,3,102,'2026-10-15','Absent'),
(28,4,202,'2026-10-02','Present'),(29,4,202,'2026-10-09','Present'),(30,4,202,'2026-10-16','Present'),
(31,5,202,'2026-10-02','Present'),(32,5,202,'2026-10-09','Present'),(33,5,202,'2026-10-16','Absent'),
(34,6,202,'2026-10-02','Present'),(35,6,202,'2026-10-09','Absent'),(36,6,202,'2026-10-16','Present')
ON DUPLICATE KEY UPDATE status=VALUES(status);

-- 1. Student-wise total marks and percentage across all recorded exams.
SELECT s.student_id,s.student_name,SUM(m.marks_obtained) AS total_marks,
       SUM(e.max_marks) AS possible_marks,
       ROUND(100*SUM(m.marks_obtained)/SUM(e.max_marks),2) AS percentage
FROM students s JOIN marks m ON m.student_id=s.student_id
JOIN exams e ON e.exam_id=m.exam_id
GROUP BY s.student_id,s.student_name ORDER BY percentage DESC;

-- 2. Subject-wise top scorers; ties are retained.
WITH subject_scores AS (
  SELECT s.subject_id,s.subject_name,st.student_id,st.student_name,
         SUM(m.marks_obtained) AS total_marks
  FROM subjects s JOIN exams e ON e.subject_id=s.subject_id
  JOIN marks m ON m.exam_id=e.exam_id
  JOIN students st ON st.student_id=m.student_id
  GROUP BY s.subject_id,s.subject_name,st.student_id,st.student_name
), ranked AS (
  SELECT *,DENSE_RANK() OVER (PARTITION BY subject_id ORDER BY total_marks DESC) AS subject_rank
  FROM subject_scores
)
SELECT subject_name,student_name,total_marks,subject_rank
FROM ranked WHERE subject_rank=1 ORDER BY subject_name;

-- 3. Rank students within their department using DENSE_RANK.
WITH student_totals AS (
  SELECT st.student_id,st.student_name,d.department_name,SUM(m.marks_obtained) AS total_marks
  FROM students st JOIN departments d ON d.department_id=st.department_id
  JOIN marks m ON m.student_id=st.student_id
  GROUP BY st.student_id,st.student_name,d.department_name
)
SELECT *,DENSE_RANK() OVER (PARTITION BY department_name ORDER BY total_marks DESC) AS department_rank
FROM student_totals ORDER BY department_name,department_rank;

-- 4. Overall exam pass percentages (a pass is marks_obtained >= that exam's pass_marks).
SELECT e.exam_id,s.subject_name,e.exam_type,
       COUNT(*) AS students_appeared,
       SUM(m.marks_obtained>=e.pass_marks) AS students_passed,
       ROUND(100*AVG(m.marks_obtained>=e.pass_marks),2) AS pass_percent
FROM exams e JOIN subjects s ON s.subject_id=e.subject_id
JOIN marks m ON m.exam_id=e.exam_id
GROUP BY e.exam_id,s.subject_name,e.exam_type ORDER BY e.exam_date;

-- 5. Students with attendance below 75%; Late counts as attended.
SELECT st.student_id,st.student_name,
       ROUND(100*SUM(a.status IN ('Present','Late'))/COUNT(*),2) AS attendance_percent
FROM students st JOIN attendance a ON a.student_id=st.student_id
GROUP BY st.student_id,st.student_name
HAVING attendance_percent < 75 ORDER BY attendance_percent;

-- 6. Semester-wise student performance.
SELECT st.student_name,e.semester,
       SUM(m.marks_obtained) AS total_marks,
       ROUND(100*SUM(m.marks_obtained)/SUM(e.max_marks),2) AS percentage
FROM students st JOIN marks m ON m.student_id=st.student_id
JOIN exams e ON e.exam_id=m.exam_id
GROUP BY st.student_id,st.student_name,e.semester ORDER BY st.student_name,e.semester;

-- 7. Compare midterm and final totals per subject; show improvement or decline.
WITH exam_totals AS (
  SELECT st.student_id,st.student_name,s.subject_id,s.subject_name,e.exam_type,
         SUM(m.marks_obtained) AS score
  FROM students st JOIN marks m ON m.student_id=st.student_id
  JOIN exams e ON e.exam_id=m.exam_id JOIN subjects s ON s.subject_id=e.subject_id
  GROUP BY st.student_id,st.student_name,s.subject_id,s.subject_name,e.exam_type
), changes AS (
  SELECT *,LAG(score) OVER (PARTITION BY student_id,subject_id ORDER BY FIELD(exam_type,'Midterm','Final')) AS previous_score
  FROM exam_totals
)
SELECT student_name,subject_name,exam_type,previous_score AS midterm_score,score AS final_score,
       score-previous_score AS score_change,
       CASE WHEN score>previous_score THEN 'Improved'
            WHEN score<previous_score THEN 'Declined' ELSE 'No change' END AS trend
FROM changes WHERE exam_type='Final' ORDER BY student_name,subject_name;

-- 8. Department-wise academic report.
SELECT d.department_name,COUNT(DISTINCT st.student_id) AS students,
       ROUND(AVG(m.marks_obtained/e.max_marks)*100,2) AS average_exam_percentage,
       ROUND(100*AVG(m.marks_obtained>=e.pass_marks),2) AS pass_rate_percent
FROM departments d JOIN students st ON st.department_id=d.department_id
JOIN marks m ON m.student_id=st.student_id JOIN exams e ON e.exam_id=m.exam_id
GROUP BY d.department_id,d.department_name ORDER BY d.department_name;

-- Extra: monthly attendance percentage.
SELECT DATE_FORMAT(a.class_date,'%Y-%m') AS attendance_month,
       st.student_name,
       ROUND(100*AVG(a.status IN ('Present','Late')),2) AS attendance_percent
FROM attendance a JOIN students st ON st.student_id=a.student_id
GROUP BY DATE_FORMAT(a.class_date,'%Y-%m'),st.student_id,st.student_name
ORDER BY attendance_month,st.student_name;
