CREATE DATABASE tugas_praktikum

USE tugas_praktikum


CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    entry_year INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE lecturers (
    lect_id INT PRIMARY KEY,
    lect_name VARCHAR(100),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_code VARCHAR(20) UNIQUE,
    course_title VARCHAR(150),
    credits INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


CREATE TABLE classes (
    class_id INT PRIMARY KEY,
    course_id INT,
    lect_id INT,
    semester VARCHAR(10), -- misal: '2025-1'
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (lect_id) REFERENCES lecturers(lect_id)
);

CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(50),
    capacity INT
);


CREATE TABLE schedules (
    schedule_id INT PRIMARY KEY,
    class_id INT,
    room_id INT,
    day_of_week VARCHAR(10), -- Mon..Sun
    start_time TIME,
    end_time TIME,
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);


CREATE TABLE enrollments (
    student_id INT,
    class_id INT,
    grade VARCHAR(2), -- contoh: 'A', 'B', 'C', NULL bila belum ada nilai
    PRIMARY KEY (student_id, class_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);
CREATE TABLE prerequisites (
    course_id INT,
    prereq_id INT,
    PRIMARY KEY (course_id, prereq_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (prereq_id) REFERENCES courses(course_id)
);


CREATE TABLE lecturer_supervisions (
    lect_id INT,
    supervisor_id INT,
    PRIMARY KEY (lect_id, supervisor_id),
    FOREIGN KEY (lect_id) REFERENCES lecturers(lect_id),
    FOREIGN KEY (supervisor_id) REFERENCES lecturers(lect_id)
);


INSERT INTO departments VALUES
(10, 'Sistem Informasi Kelautan'),
(20, 'Ilmu Komputer'),
(30, 'Biologi Kelautan');

INSERT INTO students VALUES
(2103118, 'Roni Antonius Sinabutar', 2021, 10),
(2103120, 'Salsa Aurelia', 2021, 10),
(2204101, 'Rakhil Syakira Yusuf', 2022, 10),
(2205205, 'Adit Pratama', 2022, 20),
(2306102, 'Nadia Putri', 2023, 20),
(2307107, 'Bima Mahesa', 2023, 30);

INSERT INTO lecturers VALUES
(501, 'Willdan', 10),
(502, 'Supriadi', 10),
(503, 'Ayang', 20),
(504, 'Alam', 30),
(505, 'Luthfi', 10);

INSERT INTO courses VALUES
(1001, 'KL202', 'Algoritma & Pemrograman', 3, 10),
(1002, 'KL218', 'Sistem Basis Data', 3, 10),
(1003, 'CS101', 'Pengantar Ilmu Komputer', 2, 20),
(1004, 'CS205', 'Basis Data Lanjut', 3, 20),
(1005, 'MB110', 'Biologi Laut Dasar', 2, 30),
(1006, 'KL305', 'SIG Kelautan', 3, 10);

INSERT INTO classes VALUES
(9001, 1002, 501, '2025-1'), -- SBD oleh Willdan
(9002, 1001, 502, '2025-1'), -- Algo oleh Supriadi
(9003, 1003, 503, '2025-1'), -- Pengantar IK oleh Ayang
(9004, 1005, 504, '2025-1'), -- Biologi Laut Dasar oleh Alam
(9005, 1004, 503, '2025-1'), -- Basis Data Lanjut oleh Ayang
(9006, 1006, 505, '2025-1'); -- SIG Kelautan oleh Luthfi

INSERT INTO rooms VALUES
(1, 'Lab Big Data', 30),
(2, 'Ruang Kuliah 201', 40),
(3, 'Lab Komputasi 1', 25),
(4, 'Aula 3', 100);

INSERT INTO schedules VALUES
(7001, 9001, 3, 'Monday', '08:00', '10:30'),
(7002, 9002, 2, 'Tuesday', '10:00', '12:00'),
(7003, 9003, 2, 'Wednesday', '08:00', '10:00'),
(7004, 9004, 4, 'Thursday', '13:00', '15:00'),
(7005, 9005, 3, 'Friday', '09:00', '11:30'),
(7006, 9006, 1, 'Monday', '13:00', '15:30');

INSERT INTO enrollments VALUES
(2103118, 9001, 'A'),
(2103118, 9002, 'B'),
(2103120, 9001, 'B'),
(2103120, 9006, 'A'),
(2204101, 9001, NULL),
(2204101, 9005, NULL),
(2205205, 9003, 'A'),
(2306102, 9003, 'B'),
(2306102, 9005, NULL),
(2307107, 9004, 'A');

INSERT INTO prerequisites VALUES
(1004, 1002), -- Basis Data Lanjut mensyaratkan Sistem Basis Data
(1006, 1001); -- S


USE tugas_praktikum;

SELECT s.student_id, s.student_name, d.dept_name
FROM students s
INNER JOIN departments d ON s.dept_id = d.dept_id;

SELECT cl.class_id, c.course_code, c.course_title, l.lect_name
FROM classes cl
INNER JOIN courses c ON cl.course_id = c.course_id
INNER JOIN lecturers l ON cl.lect_id = l.lect_id;

SELECT s.student_id, s.student_name
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN classes cl ON e.class_id = cl.class_id
WHERE cl.course_id = 1002;

SELECT c.course_code, c.course_title, sc.day_of_week, sc.start_time, sc.end_time, r.room_name
FROM classes cl
INNER JOIN courses c ON cl.course_id = c.course_id
INNER JOIN schedules sc ON cl.class_id = sc.class_id
INNER JOIN rooms r ON sc.room_id = r.room_id
ORDER BY c.course_code, sc.day_of_week, sc.start_time;

SELECT d.dept_name, COUNT(DISTINCT e.student_id) AS jumlah_mahasiswa
FROM enrollments e
INNER JOIN classes cl ON e.class_id = cl.class_id AND cl.semester = '2025-1'
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN departments d ON s.dept_id = d.dept_id
GROUP BY d.dept_name;

SELECT cl.class_id, l.lect_name, c.course_title
FROM classes cl
INNER JOIN lecturers l ON cl.lect_id = l.lect_id
INNER JOIN courses c ON cl.course_id = c.course_id
WHERE l.dept_id = c.dept_id;

SELECT DISTINCT s.student_id, s.student_name, c.course_title
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN classes cl ON e.class_id = cl.class_id
INNER JOIN courses c ON cl.course_id = c.course_id
WHERE s.dept_id = 10 AND c.dept_id <> s.dept_id;

SELECT c.course_code, c.course_title, pc.course_code AS prereq_code, pc.course_title AS prereq_title
FROM courses c
LEFT JOIN prerequisites p ON c.course_id = p.course_id
LEFT JOIN courses pc ON p.prereq_id = pc.course_id;
SELECT l.lect_name AS dosen, supv.lect_name AS pembina
FROM lecturers l
LEFT JOIN lecturer_supervisions ls ON l.lect_id = ls.lect_id
LEFT JOIN lecturers supv ON ls.supervisor_id = supv.lect_id;

SELECT c.course_title, cl.class_id,
       COUNT(e.student_id) AS total_mahasiswa,
       SUM(CASE WHEN e.grade IS NULL THEN 1 ELSE 0 END) AS belum_nilai
FROM enrollments e
INNER JOIN classes cl ON e.class_id = cl.class_id
INNER JOIN courses c ON cl.course_id = c.course_id
GROUP BY c.course_title, cl.class_id
HAVING SUM(CASE WHEN e.grade IS NULL THEN 1 ELSE 0 END) > 0;
SELECT s.student_id, s.student_name
FROM students s
WHERE s.dept_id = (SELECT dept_id FROM courses WHERE course_id = 1006)
  AND s.student_id NOT IN (
    SELECT e.student_id
    FROM enrollments e
    INNER JOIN classes cl ON e.class_id = cl.class_id
    WHERE cl.course_id = 1006
);

SELECT sc.day_of_week, COUNT(DISTINCT sc.class_id) AS jumlah_kelas, SUM(r.capacity) AS total_kapasitas
FROM schedules sc
INNER JOIN rooms r ON sc.room_id = r.room_id
GROUP BY sc.day_of_week;

SELECT s.student_name, COALESCE(SUM(c.credits),0) AS total_sks
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN classes cl ON e.class_id = cl.class_id
LEFT JOIN courses c ON cl.course_id = c.course_id
GROUP BY s.student_name;

SELECT c.course_title, l.lect_name, c.dept_id AS dept_mk, l.dept_id AS dept_dosen
FROM classes cl
INNER JOIN courses c ON cl.course_id = c.course_id
INNER JOIN lecturers l ON cl.lect_id = l.lect_id
WHERE cl.semester = '2025-1' AND c.dept_id <> l.dept_id;

SELECT cl.class_id, c.course_title, COUNT(e.student_id) AS jumlah_peserta, r.capacity,
       CASE WHEN COUNT(e.student_id) >= r.capacity THEN 'PENUH' ELSE 'TERSEDIA' END AS status
FROM classes cl
LEFT JOIN enrollments e ON cl.class_id = e.class_id
LEFT JOIN schedules sc ON cl.class_id = sc.class_id
LEFT JOIN rooms r ON sc.room_id = r.room_id
LEFT JOIN courses c ON cl.course_id = c.course_id
GROUP BY cl.class_id, c.course_title, r.capacity;

SELECT s.student_name, c.course_code, c.course_title, e.grade
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN classes cl ON e.class_id = cl.class_id AND cl.semester = '2025-1'
INNER JOIN courses c ON cl.course_id = c.course_id
ORDER BY s.student_name, c.course_code;

SELECT DISTINCT pc.course_title AS mata_kuliah_prasyarat
FROM prerequisites p
INNER JOIN courses pc ON p.prereq_id = pc.course_id;

SELECT supv.lect_name AS pembina, COUNT(ls.lect_id) AS jumlah_binaan
FROM lecturer_supervisions ls
INNER JOIN lecturers supv ON ls.supervisor_id = supv.lect_id
GROUP BY supv.lect_name;

SELECT s.student_name, c.course_title, r.room_name, sc.day_of_week, sc.start_time, sc.end_time
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN classes cl ON e.class_id = cl.class_id
INNER JOIN courses c ON cl.course_id = c.course_id
INNER JOIN schedules sc ON cl.class_id = sc.class_id
INNER JOIN rooms r ON sc.room_id = r.room_id
WHERE sc.day_of_week = 'Monday';

SELECT DISTINCT s.student_name, c.course_title
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN classes cl ON e.class_id = cl.class_id
INNER JOIN courses c ON cl.course_id = c.course_id
WHERE s.dept_id <> c.dept_id;

SELECT l.lect_name, c.course_title, cl.class_id
FROM lecturers l
LEFT JOIN classes cl ON l.lect_id = cl.lect_id
LEFT JOIN courses c ON cl.course_id = c.course_id
ORDER BY l.lect_name;

SELECT c.course_code, c.course_title, cl.class_id
FROM courses c
LEFT JOIN classes cl ON c.course_id = cl.course_id AND cl.semester = '2025-1'
ORDER BY c.course_code;

SELECT c.course_title AS mata_kuliah, pc.course_title AS prasyarat
FROM courses c
LEFT JOIN prerequisites p ON c.course_id = p.course_id
LEFT JOIN courses pc ON p.prereq_id = pc.course_id;

SELECT s.student_id, s.student_name, supv.lect_id AS supervisor_id, supv.lect_name AS supervisor_name,
       cl.class_id, c.course_code, c.course_title, teach.lect_id AS teacher_id, teach.lect_name AS teacher_name
FROM lecturer_supervisions ls
INNER JOIN lecturers teach ON ls.lect_id = teach.lect_id        -- supervisee (teacher)
INNER JOIN lecturers supv ON ls.supervisor_id = supv.lect_id   -- supervisor
INNER JOIN classes cl ON teach.lect_id = cl.lect_id
INNER JOIN enrollments e ON cl.class_id = e.class_id
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON cl.course_id = c.course_id;


SELECT s1.schedule_id AS jadwal1, s2.schedule_id AS jadwal2, 
       s1.room_id, r.room_name, s1.day_of_week,
       s1.start_time AS mulai1, s1.end_time AS selesai1,
       s2.start_time AS mulai2, s2.end_time AS selesai2
FROM schedules s1
INNER JOIN schedules s2
  ON s1.room_id = s2.room_id
 AND s1.day_of_week = s2.day_of_week
 AND s1.schedule_id < s2.schedule_id
 AND s1.start_time < s2.end_time
 AND s2.start_time < s1.end_time
INNER JOIN rooms r ON s1.room_id = r.room_id
ORDER BY s1.room_id, s1.day_of_week, s1.start_time;
