USE HAMID;                      --Using pre created database

CREATE TABLE STUDENTS           --Create Table of Student
(
STUDENTID INT,
FirstName VARCHAR(255),
LastName VARCHAR(255),
City VARCHAR(255),
Department VARCHAR(255),
Marks INT,
Phone INT,
Email VARCHAR(255)
)

ALTER TABLE STUDENTS                        --Altering the Phone column for data type
ALTER COLUMN Phone BIGINT;

INSERT INTO STUDENTS(STUDENTID,FirstName,LastName,City,Department,Marks,Phone,Email)     --Inserting data into table command
VALUES (101,'Ali','Khan','Karachi','CS',85,03001234567,'ali@example.com'),
       (102,'Maria','Ahmad','Lahore','IT',72,NULL,'maria@example.com'),
       (103,'Bilal','Shan','Islamabad','CS',45,03219876543,NULL),
       (104,'Mustafa','Raza','Karachi','IT',65,03331112223,'mustafa@example.com'),
       (105,'Sana','Malik','Peshawar','BBA',92,NULL,NULL),
       (106,'Ahamd','Hassan','Quetta','CS',55,03455556667,'ahmad@example.com'),
       (107,'Meerab','Fatima','Sialkot','IT',78,03123334445,'meerab@example.com'),
       (108,'Zain','Ali','Lahore','BBA',88,03009998887,'zain@example.com'),
       (109,'Mansoor','Jatoi','Karachi','CS',30,NULL,'mansoor@example.com'),
       (110,'Sara','Khan','Islamabad','IT',68,03224445556,'sara@example.com');

       SELECT* FROM STUDENTS;                                  --COMMAND TO DISPLAY ALL THE VALUES OF TABLE

       SELECT*                                                 --COMMAND TO RETRIEVE DATA OF STUDENTS OF CS DEPARTEMENT FROM KARACHI
       FROM STUDENTS
       WHERE City='Karachi'AND Department='CS';

       SELECT FirstName,City                                  --COMMAND TO RETRIEVE FirstName AND City OF STUDENTS WHO LIVE IN LAHORE OR ISLAMABAD
       FROM STUDENTS
       WHERE City='Lahore'OR City='Islamabad';

       SELECT*                                                --TO RETRIEVE ALL DATA OF STUDENTS WHO ARE NOT ENROLLED IN IT DEPARTMENT
       FROM STUDENTS
       WHERE NOT Department='IT';

       SELECT FirstName,Marks                                 --TO RETRIEVE FirstName and Marks of students whose marks are in range of 60 to 90 inclusively
       FROM STUDENTS
       WHERE  Marks BETWEEN 60 AND 90;

       SELECT*                                                --TO RETRIEVE ALL DATA OF STUDENTS WHO ARE FROM PESHAWAR OR QUETTA OR SIALKOT
       FROM STUDENTS
       WHERE City='Peshawar' OR City='Quetta' OR City='Sialkot';

       SELECT*                                                --TO RETRIEVE ALL INFORMATION OF STUDENTS WHOSE NAME STARTS FROM LETTER A
       FROM STUDENTS
       WHERE FirstName LIKE 'M%';

       SELECT*                                               --TO RETRIEVE ALL DATA OF STUDENTS WHOSE VALUES RECORDED IN Phone ARE NULL
       FROM STUDENTS
       WHERE Phone IS NULL;

       SELECT FirstName,Email                                --TO RETRIEVE FirstName AND Email OF ALL THE STUDENTS WHOSE Email IS NOT NULL 
       FROM STUDENTS
       WHERE Email IS NOT NULL;

       SELECT*                                               --TO RETRIEVE ALL DATA OF STUDENTS WITH THEIR NAME IN ASCENDING ORDER
       FROM STUDENTS
       ORDER BY FirstName ASC;

       SELECT FirstName,LastName, Marks                     --TO RETRIEVE FirstName, LastName, Marks OF STUDENTS WITH HIGHEST MARKS AT THE TOP
       FROM STUDENTS
       ORDER BY MARKS DESC;