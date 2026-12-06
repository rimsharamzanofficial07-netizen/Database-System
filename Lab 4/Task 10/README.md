A university has these rules. Students enrol in courses; a student may enrol in many courses and a course has many students; each enrolment records a grade; each course is taught by exactly one instructor; each instructor belongs to exactly one department. Draw the ER diagram, resolve any M:N with a bridge entity, mark weak entities, and complete a justification table that cites a rule for every cardinality. Attach the diagram and the table.

###
<img width="975" height="891" alt="image" src="https://github.com/user-attachments/assets/c1b68db5-c83a-432b-b80f-52cfc67b5f25" />

**1. Entities and Primary Keys**
| **Entity** | **Primary Key** | **Type** |
| :--- | :--- | :--- |
| **Student** | `StudentID` | Strong |
| **Course** | `CourseID` | Strong |
| **Enrollment** | `EnrollmentID` | Bridge / Associative |
| **Instructor** | `InstructorID` | Strong |
| **Department** | `DeptID` | Strong |

###
**2. Justification table**
| **Relationship** | **Connectivity** | **Cardinality** | **Business-rule justification** |
| :--- | :---: | :--- | :--- |
| **Student – Enrollment** | `1:M` | Student `(0,N)` ; Enrollment `(1,1)` | A student may enrol in many courses, and each enrolment belongs to one student. |
| **Enrollment – Course** | `M:1` | Enrollment `(1,1)` ; Course `(0,N)` | Each enrolment is for exactly one course, and a course may have many enrolments. |
| **Course – Instructor** | `M:1` | Course `(1,1)` ; Instructor `(0,N)` | Each course is taught by exactly one instructor, and an instructor may teach multiple courses. |
| **Instructor – Department** | `M:1` | Instructor `(1,1)` ; Department `(0,N)` | Each instructor belongs to exactly one department, and a department may have many instructors. |
