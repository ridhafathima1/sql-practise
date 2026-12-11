-- #to creeate a database
-- CREATE DATABSE company

-- connect to the DATABSE
-- \c company

-- FOR CREATING A TABLE 
-- CREATE TABLE students (
--     id INTEGER,
--     name VARCHAR(50),
--     age INTEGER
-- );

-- to view the table structure you can use this
-- \d students

-- insert data into a table
-- INSERT INTO students(id,name,age)
-- VALUES(1.'Ridha',17);

-- to retrive data from the database
-- SELECT * FROM students;

-- to select a specific item from a table
-- SELECT name FROM students;

-- to select multiple items from the table
-- SELECT name,age FROM students;

-- using WHERE to retrive a record that stasfies a specific condition
-- SELECT * FROM students
-- WHERE age=17;

-- to retrive record using comparison operators
-- SELECT * FROM students
-- WHERE age<18;

-- inserted another value into the table
-- INSERT INTO students(id,name,age)
-- VALUES(2,'Raniya',21);

-- to take another record which is not equal to one condition
-- SELECT * FROM students
-- WHERE age!=21;

-- using logical and in sql
-- SELECT * FROM students
-- WHERE age=17 AND departments='computer commerce';

-- using logical or in sql
-- SELECT * FROM students
-- WHERE age=17 or age=21;

-- using logical not in sql
-- SELECT * FROM students;
-- WHERE NOT depatments='humanities';

-- using between in sql
-- SELECT * FROM students
-- WHERE age BETWEEN 17 AND 50;
-- it includes both boundary values also

-- using IN in sql
-- SELECT * FROM students
-- WHERE department IN ('commerce','humanities');

-- using LIKE in sql
-- SELECT * FROM students
-- WHERE name LIKE 'r%';

-- using order by ascending in sql
-- SELECT * FROM students
-- ORDER BY age ASC;

-- using order by descending in sql
-- SELECT * FROM students
-- ORDER BY AGE DESC;

-- to count how many students in a table
-- SELECT COUNT(*)
-- FROM students;
-- it includes null values also

-- to count how many valid ages in this table not null values only valid VALUES
-- SELECT COUNT(age)
-- DROM students;

-- to only get unique values count  from a table 
-- SELECT COUNT(DISTINCT departments)
-- FROM students;

-- to update the existing data in table 
-- UPDATE students 
-- SET id=6
-- WHERE name='shaza';

-- to find sum of the age
-- SELECT SUM(age)
-- FROM students;

-- to find average of the age
-- SELECT AVG(age)
-- FROM students;

-- to find minimum of age
-- SELECT MIN(age)
-- FROM students;

-- to find maximum of age
-- SELECT MAX(age)
-- FROM students;

-- to group by count of departments
-- SELECT depatment,COUNT(*)
-- FROM students
-- GROUP BY departments;

-- to group by sum of age
-- SELECT departments,SUM(age)
-- FROM students
-- GROUP BY departments;

-- to group by average of age in each department
-- SELECT departments,AVG(age)
-- FROM students
-- GROUP BY departments;

-- to group by minimum of age in each department
-- SELECT departments,MIN(age)
-- FROM students
-- GROUP BY departments;

-- to group by maximum of age in each department
-- SELECT departments,MAX(age)
-- FROM students
-- GROUP BY departments;

-- using having with group by and and count the departments than 1 
-- SELECT departments,COUNT(*)
-- FROM students
-- GROUP BY departments
-- HAVING COUNT(*)>1;

-- using having group by avergae students age is greater than 30
-- SELECT departments,AVG(age)
-- FROM students
-- GROUP BY departments
-- HAVING AVG(age)>30;

-- using the group by and having doing the sum of age which students age are greater than 50
-- SELECT departments,SUM(age)
-- FROM students
-- GROUP BY departments
-- HAVING SUM(age)>50

-- using the group by and having for doing the min of age and which studemts are lessthan 18
-- SELECT departments,MIN(age)
-- FROM students
-- GROUP BY departments
-- HAVING MIN(age)<18;

-- using the group by and having for doing the mix of age and which studemts are greater than 40
-- SELECT departments,MAX(age)
-- FROM students
-- GROUP BY departments
-- HAVING MAX(age)>40;

-- Find the departments that have more than one student AND an average age greater than 30.
-- SELECT departments,AVG(age),COUNT(*)
-- FROM students
-- GROUO BY departments
-- HAVING AVG(age)>30,COUNT(*)>1;

-- Find departments where the total age is greater than 50 OR the number of students is greater than 1.
-- SELECT departments SUM(age),COUNT(*)
-- FROM students
-- GROUP BY departments
-- HAVING SUM(age)>50 OR  COUNT(*)>1

-- Find the departments where the average age is between 20 and 50.
--  SELECT depatments,AVG(age)
--  FROM students
--  GROUP BY depatments
--  HAVING AVG(age)>=20 AND AVG(age)<=50;

-- Find the department with the highest average student age.
-- SELECT departments,AVG(age)
-- FROM students
-- GROUP BY departments
-- ORDER BY AVG(age) DESC
-- LIMIT 1;

-- Find the two departments with the lowest average student age
-- SELECT departments,AVG(age)
-- FROM students
-- GROUP BY departments
-- ORDER BY AVG(age) ASC;
-- LIMIT 2;

-- Find the department with the highest total age.
-- SELECT depatments,SUM(age)
-- FROM students
--  GROUP BY depatments
-- ORDER BY SUM(age) DESC
-- LIMIT 1;

-- Find the three departments with the highest number of students.
-- SELECT departments,COUNT(*)
-- FROM students
-- GROUP BY depatments
-- ORDER BY COUNT(*) DESC
-- LIMIT 3;

-- Find the number of students in each department and display the departments alphabetically.
-- SELECT depatments,COUNT(*)
-- FROM students
-- GROUP BY depatments
-- ORDER BY depatments ASC;

-- Find the average age of students in each department and arrange the results from highest average to lowest average.
-- SELECT depatments,AVG(age)
-- FROM students
-- GROUP BY depatments
-- ORDER BY AVG(age) DESC;

-- Find the total number of students and the average age of all students in a single query.
-- SELECT COUNT(*),AVG(age)
-- FROM students;

-- Find the total age, minimum age and maximum age of all students in a single query.
-- SELECT SUM(age),MIN(age),MAX(age)
-- FROM students;

-- Find the number of unique departments in the students table.
-- SELECT COUNT(DISTINCT depatments)
-- FROM students;

-- Find the average age of students whose department is Computer Commerce.
-- SELECT AVG(age)
-- FROM students
-- WHERE depatments='computer commerce'

-- PRACTICALS OF JOIN
-- combine two tables name and mark
-- first you need to create two table so i created one table names student it includes id and name of some students and then i created another table called mark it contain the mark and id only so there we are gonna do the combining the student name with the other table mark so i am only giving the part of code to combine the data using the join in sql 
-- SELECT student.name,mark.mark (select data from the both tables that we want to combine)
-- FROM student (give the first table name)
-- JOIN mark(give the second table name)
-- ON student.id=mark.student_id(this condition is used to chech the id in the first table is similiar to thr id in the second table)

-- if we want to take or get every databases that we created we can give the command
-- \dt

-- to connect to postgres
-- \c postgres

-- to get every tables that we created 
-- \dt

--  convert a table into 1nf
--  INSERT INTO students
--  VALUES(1,'RIDHA','SQL'),
--  (2,'RIDHA','PYTHON'),
--  (3,'RANIYA','JAVA'),
--  (4,'RANIYA','REACT');

-- example of denormalization
-- SELECT student.student_id,student.student_name,courses.courses_name
-- FROM student
-- JOIN courses
-- ON student.student_id=courses.courses_name
 
 TO ADD COLUMN INTO A TABLE
 ALTER TABLE student
 ADD COLUMN emil VARCHAR(50);
 