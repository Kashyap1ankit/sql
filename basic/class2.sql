SELECT * FROM Student  WHERE department_id IN (1,2);
SELECT * FROM TEACHER WHERE salary BETWEEN 30000 AND 60000;

-- Display students whose firstname starts with the letter 'A' using LIKE
SELECT * FROM Student WHERE firstname LIKE 'A%';

-- Display students whose firstname ends with 'n' using LIKE.
SELECT * FROM Student WHERE firstname LIKE '%n';
-- Display students who has ee anyehere in firstname.
SELECT * FROM Student WHERE firstname LIKE '%ee%';

-- Display students whose firstname starts with Om and have 2 more characters after that.
SELECT * FROM Student WHERE firstname LIKE 'Om__';
-- Display students whose firstname starts with the letter 'A' or 'R'
SELECT * FROM student WHERE firstname ~ '[AR]';

SELECT * FROM TEACHER WHERE salary>30000 AND department_id NOT IN (2);
SELECT * FROM TEACHER WHERE salary BETWEEN 25000 AND 60000 AND department_id IN (1,3);
-- Display students who belong to department 1 AND have a mentor assigned.
SELECT * FROM STUDENT  WHERE department_id = 1 AND mentor_id IS NOT NULL;

-- Display teachers whose salary is greater than ANY salary of teachers belonging to department 1
SELECT * FROM TEACHER WHERE salary > ANY (
    SELECT salary FROM TEACHER WHERE department_id =1
);
-- Display teachers whose salary is greater than ALL salaries of teachers belonging to department 1
SELECT * FROM TEACHER WHERE salary > ALL (
     SELECT salary FROM TEACHER WHERE department_id =1 
);
-- Display teachers whose salary is equal to ANY salary of teachers belonging to department
SELECT * FROM TEACHER WHERE salary = ANY (
    SELECT salary FROM TEACHER WHERE  department_id != 1 AND department_id = 1
);

-- Display students who have at least one enrollment record using EXISTS.
SELECT * FROM STUDENT s WHERE EXISTS (
    SELECT  1 FROM ENROLLMENT e WHERE s.id = e.student_id
);
-- Display students who have no enrollment record using EXISTS.
SELECT * FROM STUDENT s WHERE NOT EXISTS (
    SELECT  1 FROM ENROLLMENT e WHERE s.id = e.student_id
);

-- Display courses that have at least one student enrolled using EXISTS

SELECT * FROM COURSES c WHERE EXISTS (
    SELECT 1 FROM ENROLLMENT  e WHERE e.student_id IS NOT NULL AND c.id = e.course_id
);

-- Display departments that have at least one teacher assigned to them using EXISTS.
SELECT * FROM DEPARTMENT d WHERE EXISTS (
    SELECT 1 FROM TEACHER t WHERE t.department_id = d.id
);

SELECT * FROM STUDENT;
SELECT * FROM DEPARTMENT;
SELECT * FROM TEACHER;
SELECT * FROM ENROLLMENT;
SELECT * FROM COURSES;