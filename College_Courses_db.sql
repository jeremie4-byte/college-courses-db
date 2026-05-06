CREATE DATABASE College_Courses_db; 
USE College_Courses_db; 

CREATE TABLE Admins(
	AdminID INT AUTO_INCREMENT PRIMARY KEY,
    AdminFirstName VARCHAR(50) NOT NULL,
    AdminLastName VARCHAR(50) NOT NULL,
    AdminEmail VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP -- Automatic updates should there be modifications
    ); 
    
CREATE TABLE Teachers(
	TeacherID INT AUTO_INCREMENT PRIMARY KEY,
    TeacherFirstName VARCHAR(50) NOT NULL,
    TeacherLastName VARCHAR(50) NOT NULL,
    TeacherEmail VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
    
CREATE TABLE Students(
	StudentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentFirstName VARCHAR(50) NOT NULL,
    StudentLastName VARCHAR(50) NOT NULL,
    StudentEmail VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
    
CREATE TABLE Departments(
	DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    FacultyName VARCHAR(50) NOT NULL UNIQUE,
    DepartmentCode VARCHAR(3) NOT NULL UNIQUE,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
    
CREATE TABLE Courses(
	CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    CourseCode VARCHAR(7) NOT NULL UNIQUE,
    CourseType VARCHAR(10) NOT NULL, 
    CONSTRAINT MandatoryOrElective CHECK (CourseType IN( 'Core', 'Elective')),
    MaxEnrollment INT NOT NULL,
    CONSTRAINT EnrollmentNumberLimit CHECK (MaxEnrollment >= 20 AND MaxEnrollment <= 50), -- Define constraint in FR and NFR 
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
    
CREATE TABLE CourseAvailability(
	CourseAvailabilityID INT AUTO_INCREMENT PRIMARY KEY,
    AdminID INT NOT NULL,
    FOREIGN KEY (AdminID) REFERENCES Admins(AdminID), 
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    CourseID INT NOT NULL,
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    Semester VARCHAR(10) NOT NULL,
    CONSTRAINT FallSpringOrSummerSemester CHECK (Semester= 'Fall' OR Semester= 'Spring' OR Semester= 'Summer'), -- Define constraint in FR and NFR 
    AcademicYear INT NOT NULL, 
    CONSTRAINT YearsAvailability CHECK (AcademicYear >= 2024 AND AcademicYear <= 2026), -- Define constraint in FR and NFR 
    UNIQUE (CourseID, Semester, AcademicYear),
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
    
Create Table TeacherCourses (
	TeacherID INT NOT NULL,
    CourseAvailabilityID INT NOT NULL,
    PRIMARY KEY(TeacherID, CourseAvailabilityID),
    FOREIGN KEY (TeacherID) REFERENCES Teachers(TeacherID),
    FOREIGN KEY (CourseAvailabilityID) REFERENCES CourseAvailability(CourseAvailabilityID),
    AcademicRole VARCHAR(20) NOT NULL,
    CONSTRAINT chk_teacher_role CHECK (AcademicRole IN ('Lecturer', 'Assistant', 'Coordinator')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
    
CREATE TABLE StudentEnrollments (
	StudentID INT NOT NULL,
    CourseAvailabilityID INT NOT NULL,
    PRIMARY KEY(StudentID, CourseAvailabilityID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID) ON DELETE CASCADE,
    FOREIGN KEY (CourseAvailabilityID) REFERENCES CourseAvailability(CourseAvailabilityID), 
    Grade INT NULL, 
    CHECK (Grade BETWEEN 0 AND 100),
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
    
    CREATE VIEW StudentResults AS 
    SELECT
		StudentID,
        CourseAvailabilityID,
        Grade,
        CASE
			WHEN Grade IS NULL THEN 'Pending'
			WHEN Grade >= 50 THEN 'Pass'
            ELSE 'Fail'
		END AS Result
	FROM StudentEnrollments; 
    
-- ====================
-- DATA ENTRIES
-- ====================

-- Admins Entries 

INSERT INTO Admins (AdminFirstName, AdminLastName, AdminEmail)
VALUES
('Brian', 'Doe', 'Brian_Doe@uOttawa.edu'),
('John', 'Malone', 'John_Malone@uOttawa.edu'),
('Jenny', 'Kratz', 'Jenny_Kratz@uOttawa.edu');

-- Teacher Entries

INSERT INTO Teachers (TeacherFirstName, TeacherLastName, TeacherEmail)
VALUES
('Katie', 'Lainster', 'Katie_Lainster@uOttawa.edu'),
('George', 'Orwell', 'George_Orwell@uOttawa.edu'),
('Ryan', 'Boyd', 'Ryan_Boyd@uOttawa.edu'),
('Sadie', 'Graham', 'Sadie_Graham@uOttawa.edu'),
('Kimberly', 'Clark', 'Kimberly_Clark@uOttawa.edu'),
('Meridith', 'Lortie', 'Meridith_Lortie@uOttawa.edu'),
('Michael', 'Daza', 'Michael_Daza@uOttawa.edu');

-- Student Entries 

INSERT INTO Students (StudentFirstName, StudentLastName, StudentEmail)
VALUES 
('Christian', 'Garriga', 'Christian_Garriga@uOttawa.edu'),
('Daniel', 'Herard', 'Daniel_Herard@uOttawa.edu'),
('Eve', 'Sandler', 'Eve_Sandler@uOttawa.edu'),
('Persila', 'Steinfeld', 'Persila_Steinfeld@uOttawa.edu'),
('Anastasia', 'Lewis', 'Anastasia_Lewis@uOttawa.edu'),
('Mackenzie', 'Goldhart', 'Mackenzie_Goldhart@uOttawa.edu'),
('Dean', 'Breuning', 'Dean_Breauning@uOttawa.edu'),
('Sophia', 'Vergara', 'Sophia_Vergara@uOttawa.edu'),
('John', 'Dillon', 'John_Dillon@uOttawa.edu'),
('Lea', 'Schramm', 'Lea_Schramm@uOttawa.edu'),
('Felicia', 'Augustine', 'Felicia_Augustine@uOttawa.edu'),
('Jason', 'Danis', 'Jason_Danis@uOttawa.edu'),
('Zachary', 'Caspar', 'Zachary_Caspar@uOttawa.edu'),
('Carlos', 'Acosta', 'Carlos_Acosta@uOttawa.edu'),
( 'Carole', 'Demontigny', 'Carole_Demontigny@uOttawa.edu'),
( 'Kyra', 'Rosato', 'Kyra_Rosato@uOttawa.edu'),
( 'Joshua', 'Campsall', 'Joshua_Campsall@uOttawa.edu'),
( 'Myriam', 'Audet', 'Myriam_Audet@uOttawa.edu'),
( 'Enrique', 'Gonzales', 'Enrique_Gonzales@uOttawa.edu'),
( 'Sasha', 'Nikitin', 'Sasha_Nikitin@uOttawa.edu'); 

-- Department Entries

INSERT INTO Departments(FacultyName, Departmentcode)
VALUES
('Nursing', 'NUR'),
('Engineering', 'ENG'),
('Social Sciences', 'SS'),
('Business', 'BUS'),
('Medicine', 'MED'),
('Communications', 'COM'),
('Law', 'LAW'),
('Architecture', 'ARC'),
('Mathematics', 'MAT'),
('Physics', 'PHY'),
('Biology', 'BIO'),
('Chemistry', 'CHM'),
('History', 'HIS'),
('Philosophy', 'PHI'),
('Arts', 'ART'),
('Theology', 'THE'),
('Political Sciences', 'POL'),
('Criminology', 'CRI'),
('English Literature', 'ENL'),
('Education', 'EDU'),
('Agriculture', 'AGR');

-- Courses Entries

INSERT INTO Courses (CourseName, CourseCode, CourseType, MaxEnrollment)
VALUES
('Fundamentals of Nursing', 'NUR101', 'Core', 50), -- Nursing
('Patient Care Ethics', 'NUR222', 'Elective', 35), -- Nursing
('Calculus I', 'MAT151', 'Core', 50), -- Mathematics
('Differential Geometry', 'MAT312', 'Elective', 45), -- Mathematics
('Introduction to Business', 'BUS101', 'Core', 50), -- Business
('Marketing Management', 'BUS242', 'Elective', 30), -- Business
('Constitutional Law', 'LAW151', 'Core', 50), -- Law
('Criminal Procedure', 'LAW251', 'Core', 45), -- Law
('Organic Chemistry', 'CHM201', 'Core', 50), -- Chemistry
('Landscape Architecture', 'ARC422', 'Elective', 25), -- Architecture
('Oncology Treatments', 'MED243', 'Elective', 40), -- Medicine
('Human Anatomy II', 'MED251', 'Core', 50), -- Medicine
('Epistemology', 'PHI211', 'Core', 40), -- Philosophy
('Creative Writing', 'ENL151', 'Core', 50), -- English Litterature
('Environmental Engineering', 'ENG301', 'Core', 50), -- Engineering
('Quantum Mechanics', 'PHY401', 'Core', 50), -- Physics
('Cell Biology', 'BIO221', 'Core', 45), -- Biology
('Medieval Europe', 'HIS354', 'Elective', 20), -- History
('Research Methods in Criminology', 'CRI451', 'Core', 50), -- Criminology
('Irrigation and Water Management', 'AGR351', 'Core', 45), -- Agriculture
('Public Speaking', 'COM252', 'Elective', 20); -- Communications

-- CourseAvailability Entries

INSERT INTO CourseAvailability (AdminID, DepartmentID, CourseID, Semester, AcademicYear)
VALUES
(1, 1, 1, 'Fall', 2024),
(1, 1, 2, 'Spring', 2026),
(2, 9, 3, 'Fall', 2026),
(2, 9, 4, 'Summer', 2025),
(1, 4, 5, 'Spring', 2025),
(1, 4, 6, 'Summer', 2024),
(1, 7, 7, 'Fall', 2026),
(1, 7, 8, 'Spring', 2026),
(2, 12, 9, 'Fall', 2024),
(2, 8, 10, 'Summer', 2025),
(1, 5, 11, 'Spring', 2026),
(1, 5, 12, 'Fall', 2024),
(2, 14, 13, 'Fall', 2025),
(3, 19, 14, 'Spring', 2024),
(1, 2, 15, 'Fall', 2026),
(2, 10, 16, 'Fall', 2026),
(2, 11, 17, 'Spring', 2025),
(2, 13, 18, 'Spring', 2025),
(3, 18, 19, 'Spring', 2026),
(3, 21, 20, 'Fall', 2026),
(1, 6, 21, 'Summer', 2024);

-- TeacherCourses Entries

INSERT INTO TeacherCourses (TeacherID, CourseAvailabilityID, AcademicRole)
VALUES
(6, 1, 'Lecturer'),
(6, 2, 'Assistant'),
(2, 3, 'Assistant'),
(2, 4, 'Lecturer'),
(1, 5, 'Coordinator'),  
(1, 6, 'Assistant'),
(4, 7, 'Lecturer'),
(4, 8, 'Lecturer'),
(7, 9, 'Coordinator'),
(7, 10, 'Lecturer'),
(5, 11, 'Assistant'),
(5, 12, 'Lecturer'),
(3, 13, 'Coordinator'),
(3, 14, 'Assistant'),
(4, 15, 'Assistant'),
(2, 16, 'Coordinator'),
(6, 17, 'Coordinator'),
(3, 18, 'Lecturer'),
(7, 19, 'Assistant'),
(5, 20, 'Coordinator'),
(1, 21, 'Lecturer');

INSERT INTO StudentEnrollments (StudentID, CourseavailabilityID, Grade)
VALUES
(1, 1, 95),
(1, 2, NULL),
(1, 18, 45),
(2, 5, 69),
(2, 6, 73),
(2, 21, 89),
(3, 12, 43),
(3, 13, 54),
(3, 4, 99),
(4, 7, NULL),
(4, 8, NULL),
(4, 6, 78),
(5, 9, 67),
(5, 13, 88),
(5, 17, 47),
(6, 19, NULL), 
(6, 21, 94),
(6, 18, 70),
(7, 14, 66),
(7, 13, 44),
(7, 21, 82),
(8, 20, NULL),
(8, 21, 56),
(8, 4, 32),
(9, 16, NULL),
(9, 3, NULL),
(9, 4, 53),
(10, 1, 87),
(10, 2, NULL),
(10, 14, 97),
(11, 5, 87),
(11, 6, 74),
(11, 15, NULL),
(12, 14, 62),
(12, 19, NULL),
(12, 11, NULL),
(13, 1, 49),
(13, 2, 61),
(13, 3, NULL),
(14, 16, NULL),
(14, 15, NULL),
(14, 21, 77),
(15, 3, NULL),
(15, 4, 47),
(15, 9, 56),
(16, 7, NULL),
(16, 8, NULL),
(16, 6, 96),
(17, 9, 69),
(17, 17, 45),
(17, 3, NULL),
(18, 10, 78),
(18, 3, NULL),
(18, 21, 84),
(19, 11, NULL),
(19, 12, 44), 
(19, 2, NULL),
(20, 13, 75),
(20, 14, 86),
(20, 6, 77);

-- Table Results

SELECT * FROM Admins;
SELECT * FROM Teachers;
SELECT * FROM Students;
SELECT * FROM Departments;
SELECT * FROM Courses;
SELECT * FROM CourseAvailability;
SELECT * FROM TeacherCourses;
SELECT * FROM StudentEnrollments; 