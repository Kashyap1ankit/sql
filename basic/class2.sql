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

-- Display students whose department_id matches ANY department ID found in the teacher table.
SELECT * FROM STUDENT WHERE department_id = ANY (
    SELECT department_id FROM TEACHER 
);

-- Display teachers whose salary is greater than 30,000, belong to department 1 or 2, and whose name starts with 'A'.

SELECT id, full_name, salary FROM TEACHER WHERE salary > 30000 AND department_id IN (1,2) AND full_name LIKE 'A%';

-- Display courses whose department ID is NOT IN the departments where teachers earn more than 50,000.
SELECT course_name FROM COURSES c WHERE NOT EXISTS (
    SELECT 1 FROM TEACHER t WHERE salary > 50000 AND  t.department_id  = c.department_id
);

SELECT course_name FROM COURSES WHERE department_id NOT IN(
    SELECT department_id FROM TEACHER WHERE salary > 50000
);

-- Display students who are enrolled in courses belonging to department 1 using IN.

SELECT * FROM STUDENT WHERE id IN (
    SELECT student_id FROM ENROLLMENT WHERE course_id IN (
        SELECT id FROM COURSES WHERE department_id =1 
    )
);

-- optimised

SELECT * FROM STUDENT s WHERE EXISTS (
    SELECT 1  FROM ENROLLMENT e INNER JOIN COURSES c ON e.course_id = c.id WHERE s.id = e.student_id AND c.department_id = 1
);

-- Display students who are enrolled in at least one course taught by a teacher using nested EXISTS.

SELECT * FROM STUDENT s WHERE EXISTS (
    SELECT 1 FROM ENROLLMENT e WHERE e.student_id = s.id AND EXISTS (
        SELECT 1 FROM COURSES c WHERE c.id = e.course_id AND c.tutor_id = s.mentor_id
    )
);
-- Display departments that have students but no teachers using EXISTS and NOT EXIS

SELECT * FROM DEPARTMENT d WHERE EXISTS (
    SELECT 1 FROM STUDENT s WHERE s.department_id = d.id

) AND NOT EXISTS (
    SELECT 1 FROM TEACHER t WHERE t.department_id = d.id
);
-- Display teachers whose salary is greater than the average salary of all teachers using a subquery.
SELECT * FROM TEACHER WHERE salary >(
    SELECT AVG(salary) FROM TEACHER) ;

    

SELECT * FROM STUDENT;
SELECT * FROM DEPARTMENT;
SELECT * FROM TEACHER;
SELECT * FROM ENROLLMENT;
SELECT * FROM COURSES;