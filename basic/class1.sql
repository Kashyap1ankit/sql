CREATE TABLE Student (
  Id INT UNIQUE NOT NULL,
  name VARCHAR(50) NOT NULL,
  email VARCHAR(50) NOT NULL
);

ALTER TABLE Student ALTER COLUMN Id ADD GENERATED ALWAYS AS IDENTITY;
ALTER TABLE Student RENAME COLUMN name TO firstname;



INSERT INTO Student (firstname,email) VALUES ('sumit','sumit@gmail.com');

SELECT * FROM Student;

-- PART 1 ---------------------------------------




CREATE TABLE Department(
  Id SERIAL NOT NULL PRIMARY KEY,
  department_name VARCHAR(50) NOT NULL
);

CREATE TABLE Teacher (
Id SERIAL NOT NULL PRIMARY KEY,
full_name VARCHAR(50) NOT NULL,
salary INT NOT NULL,
department_id Int REFERENCES Department(Id) 
);

CREATE TABLE Courses(
  Id SERIAL NOT NULL PRIMARY KEY,
  course_name VARCHAR(50) NOT NULL,
  tutor_id Int REFERENCES Teacher(id) ,
  department_id INT REFERENCES Department(Id)
  );

CREATE TABLE Enrollment(
  Id SERIAL NOT NULL PRIMARY KEY,
  course_id INT REFERENCES Courses(Id),
  student_id INT REFERENCES Student(Id)
);


ALTER TABLE Student
ADD COLUMN mentor_id INT REFERENCES Teacher(Id),
ADD COLUMN department_id INT REFERENCES Department(Id);

ALTER TABLE Enrollment DROP COLUMN Id;
ALTER TABLE Enrollment ADD PRIMARY KEY (course_id,student_id);

ALTER TABLE Enrollment 
ADD CONSTRAINT fk_enrollment_course FOREIGN KEY(course_id) REFERENCES Courses(Id) ON DELETE CASCADE,
ADD CONSTRAINT fk_enrollment_student FOREIGN KEY(student_id) REFERENCES Student(Id) ON DELETE CASCADE;

ALTER TABLE Courses 
ADD CONSTRAINT courses_department_id_fkey FOREIGN KEY(department_id) REFERENCES Department(Id) ON DELETE CASCADE,
ADD CONSTRAINT courses_tutor_id_fkey FOREIGN KEY(tutor_id) REFERENCES Teacher(Id) ON DELETE CASCADE;

ALTER TABLE Courses 
DROP CONSTRAINT courses_department_id_fkey,
DROP CONSTRAINT  courses_tutor_id_fkey;



ALTER TABLE Teacher 
ADD CONSTRAINT teacher_department_id_fkey FOREIGN KEY(department_id) REFERENCES Department(Id) ON DELETE CASCADE;

ALTER TABLE Teacher 
DROP CONSTRAINT teacher_department_id_fkey;

--Insertion

INSERT INTO DEPARTMENT (department_name) VALUES 
('cse'),
('ece'),
('ee'),
('me');

INSERT INTO TEACHER (full_name,salary,department_id) VALUES 
('Shyam Singh Rajput',50000,1),
('Late Rajeev Ghosh',75000,2),
('Manish Rathi',150000,3),
('Shyam Rajput',35000,4);

INSERT INTO Student (firstname,email,mentor_id,department_id) VALUES 
('Ankit Kashyap','ankit@gmil.com',1,1),
('Rohit Kashyap','rohit@gmil.com',1,1),
('Ankit Jha','jhaankit@gmil.com',3,2),
('Omee','omee@gmil.com',2,4);

INSERT INTO Enrollment (course_id,student_id) VALUES 
(1,36),
(1,39),
(1,38),
(4,36),
(4,38),
(4,37),
(3,38);