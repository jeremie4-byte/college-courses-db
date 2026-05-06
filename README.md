# College Courses Management Database
**University of Liverpool — Databases and Information Systems | MCS Program**

A relational database for a college course management system, designed and implemented using MySQL RDBMS.

---

## Overview

This project models a college environment where admins control course availability, teachers are assigned to courses and grade students, and students enroll in admin-approved offerings. The schema was built around five core parent tables — **Admins, Teachers, Students, Courses, and Departments** — from which all relationship tables are derived.

---

## Schema Structure

| Table | Description |
|---|---|
| `Admins` | Manages course availability and teacher assignments |
| `Teachers` | Assigned to course offerings with a defined academic role |
| `Students` | Enroll in available courses and receive grades |
| `Courses` | Stores course metadata including type (Core/Elective) and max enrollment |
| `Departments` | Parent table for faculty groupings |
| `CourseAvailability` | Central junction table linking Admins, Departments and Courses by semester |
| `TeacherCourses` | Maps teachers to course offerings with roles: Lecturer, Assistant, Coordinator |
| `StudentEnrollments` | Records student enrollments and grades (0–100) |

---

## Key Design Decisions

- **3NF Compliance** — Departments extracted into a dedicated table to eliminate transitive dependencies
- **ACID Compliance** — InnoDB storage engine ensuring data integrity
- **Auditability** — `created_at` and `updated_at` timestamps on every table
- **GDPR Alignment** — Data minimisation across user tables + `ON DELETE CASCADE` on student records
- **CHECK Constraints** — Semester restricted to Fall/Spring/Summer, enrollment capped at 20–50, grades between 0–100
- **StudentResults VIEW** — Dynamically computes Pass/Fail outcomes from the Grade column using a CASE expression

---

## Files

| File | Description |
|---|---|
| `College_Courses_db.sql` | Full schema with data entries |
| `College_Courses_db_backup.sql` | Warm backup via mysqldump |
| `College_Courses_ERD.drawio` | Editable ERD source file |
| `College_Courses_ERD_drawio.png` | ERD diagram |
| `Technical_Report_MMA_.docx` | Full technical report |
| `Functional_and_Non-Functional_Requirements_MMA_.docx` | Requirements documentation |

---

## ERD

![ERD](College_Courses_ERD_drawio.png)

---

## Data Summary

- 3 Admins
- 7 Teachers
- 20 Students
- 21 Departments & Courses
- 21 Course Offerings
- 21 Teacher Assignments
- 60 Student Enrollments
