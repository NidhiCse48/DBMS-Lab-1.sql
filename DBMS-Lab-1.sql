SQL> CREATE DATABASE CollegeDB;
CREATE DATABASE CollegeDB
*
ERROR at line 1:
ORA-01501: CREATE DATABASE failed 
ORA-01100: database already mounted 


SQL> USE CollegeDB;
SP2-0734: unknown command beginning "USE Colleg..." - rest of line ignored.
SQL> CREATE TABLE Student (
  2  RollNo INT,
  3  Name VARCHAR(50),
  4  Dept VARCHAR(20),
  5  Age INT,
  6  MobileNo VARCHAR(15),
  7  City VARCHAR(20),
  8  Semester INT
  9  );
CREATE TABLE Student (
             *
ERROR at line 1:
ORA-00955: name is already used by an existing object 


SQL> CREATE TABLE Course(
  2  CourseID INT,
  3  CourseName VARCHAR(50),
  4  Credits INT
  5  );

Table created.

SQL> ALTER TABLE Student ADD City VARCHAR(30);
ALTER TABLE Student ADD City VARCHAR(30)
                        *
ERROR at line 1:
ORA-01430: column being added already exists in table 


SQL> ALTER TABLE Student ADD Semester INT;
ALTER TABLE Student ADD Semester INT
                        *
ERROR at line 1:
ORA-01430: column being added already exists in table 


SQL> ALTER TABLE Student RENAME COLUMN Phone TO MobileNo;
ALTER TABLE Student RENAME COLUMN Phone TO MobileNo
*
ERROR at line 1:
ORA-00957: duplicate column name 


SQL> DROP TABLE Course;

Table dropped.

SQL> INSERT INTO Student VALUES (101, 'Rahul', 'CSE', 21, '9876543210', 'Delhi', 3);
INSERT INTO Student VALUES (101, 'Rahul', 'CSE', 21, '9876543210', 'Delhi', 3)
            *
ERROR at line 1:
ORA-00913: too many values 


SQL> INSERT INTO Student VALUES (102, 'Amit', 'ECE', 20, '9876543222', 'Patna', 2);
INSERT INTO Student VALUES (102, 'Amit', 'ECE', 20, '9876543222', 'Patna', 2)
            *
ERROR at line 1:
ORA-00913: too many values 


SQL> INSERT INTO Student VALUES (103, 'Neha', 'CSE', 22, '9876543333', 'Gaya', 4);
INSERT INTO Student VALUES (103, 'Neha', 'CSE', 22, '9876543333', 'Gaya', 4)
            *
ERROR at line 1:
ORA-00913: too many values 


SQL> INSERT INTO Student VALUES (104, 'Priya', 'ME', 19, '9876543444', 'Ranchi', 1);
INSERT INTO Student VALUES (104, 'Priya', 'ME', 19, '9876543444', 'Ranchi', 1)
            *
ERROR at line 1:
ORA-00913: too many values 


SQL> INSERT INTO Student VALUES (105, 'Rohit', 'CSE', 23, '9876543555', 'Muzaffarpur', 5);
INSERT INTO Student VALUES (105, 'Rohit', 'CSE', 23, '9876543555', 'Muzaffarpur', 5)
            *
ERROR at line 1:
ORA-00913: too many values 


SQL> SELECT * FROM Student;

    ROLLNO DEPT                                                      AGE        
---------- -------------------------------------------------- ----------        
MOBILENO        CITY                             SEMESTER                       
--------------- ------------------------------ ----------                       
       101 CSE                                                        23        
9876543210      Patna                                   3                       
                                                                                
       102 CSE                                                        24        
9123456780      Gaya                                    3                       
                                                                                
       103 ECE                                                        25        
9988776655      Delhi                                   4                       
                                                                                

    ROLLNO DEPT                                                      AGE        
---------- -------------------------------------------------- ----------        
MOBILENO        CITY                             SEMESTER                       
--------------- ------------------------------ ----------                       
       104 ME                                                         26        
9090909090      Noida                                   5                       
                                                                                

SQL> SELECT*FROM Student WHERE Dept='CSE';

    ROLLNO DEPT                                                      AGE        
---------- -------------------------------------------------- ----------        
MOBILENO        CITY                             SEMESTER                       
--------------- ------------------------------ ----------                       
       101 CSE                                                        23        
9876543210      Patna                                   3                       
                                                                                
       102 CSE                                                        24        
9123456780      Gaya                                    3                       
                                                                                

SQL> SELECT * FROM Student WHERE Age > 20;

    ROLLNO DEPT                                                      AGE        
---------- -------------------------------------------------- ----------        
MOBILENO        CITY                             SEMESTER                       
--------------- ------------------------------ ----------                       
       101 CSE                                                        23        
9876543210      Patna                                   3                       
                                                                                
       102 CSE                                                        24        
9123456780      Gaya                                    3                       
                                                                                
       103 ECE                                                        25        
9988776655      Delhi                                   4                       
                                                                                

    ROLLNO DEPT                                                      AGE        
---------- -------------------------------------------------- ----------        
MOBILENO        CITY                             SEMESTER                       
--------------- ------------------------------ ----------                       
       104 ME                                                         26        
9090909090      Noida                                   5                       
                                                                                

SQL> UPDATE Student SET City='Patna' WHERE Name='Rahul';
UPDATE Student SET City='Patna' WHERE Name='Rahul'
                                      *
ERROR at line 1:
ORA-00904: "NAME": invalid identifier 


SQL> UPDATE Student SET Age = Age + 1;

4 rows updated.

SQL> DELETE FROM Student WHERE RollNo=105;

0 rows deleted.

SQL> DELETE FROM Student;

4 rows deleted.

SQL> SPOOL OFF;
