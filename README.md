# Arcane Student Journal

A small command-line app that lets the Magic Academy staff manange students and their grades, and generate simple reports (like average and top students).


## Features

- Create students
- Add grades
- See the list of all students
- Check a student's average
- See who is doing best


## Project Goals & Non-Goals

### Goals

1. Store students and their grades in memory
- Each student has a name and a list of grades
2. Let the user manage students via a text menu
Example actions:
- Add new student
- Add a grade to existing student
- Show all students
- Show details of one student
3. Provide simple reports
- Calculate average grade for a student
- Show the best performing student (highest average)
4. Use Swift concepts explicitly:
- At least 1 struct
- At least 1 separate funcion per menu action
- Use arrays and/or dictionaries
- Use loops and if/else logic

### Non-Goals (Not required in v1)
- Saving data to files or database (no persistence needed)
- Fancy UI (no graphics, just console)
- Handling thousands of students (performance is not a focus)


## Required Actions (user stories)

### Story 1: Add a new student
As a teacher, I want to add a new student with a name, so that I can track their grades later.

#### Behavior: 
- Ask: `Enter student name: `
- Read line from input
- Create a `Student` with empty grades
- Store it in the students collection
- Confirm to user `Student 'Hermione Granger'added successfully!"`


### Story 2: Add a grade to a student
As a teacher, I want to add a grade for a student, so that their academic progress is recorded.

#### Behavior:
- Ask for the student name
- Find the student in your collection
(if not found -> show "Student not found" and return to menu)
- Ask: `Enter the grade (0 - 10): `
- Convert to Int (if conversion fails, show error and igore)
- Append the grade to `student.grades`


### Story 3: Show all students
As a teacher, I want to see a list of all students, so that I know who is registered.

#### Behavior:
Print all student's names, one per line.
Example
```
Students:
- Harry potter
- Hermione Granger
- Ron Weasley
```
If none exists, print "No students yet."

### Story 4: Show details of one student
As a teacher, I want to see a specific student's grades and average, so that I can quickly review their performance

#### Behavior:
If found, show something like:
```
Student: Hermione Granger
Grades: 10, 9, 10
Average: 9.65
```
If student has no grades yet, say: "No grades yet for this student"


### Story 5: Show the best student
As a headmaster, I want to see the best performing student, so that I can reward them

#### Behavior: 
- go through all students who have *at least one grade*
- compute each student's average
- find the highest average
- print:
```
Best student is Hermione Granger with average 9.65
```
If there is no students or no grades, show a helpful message
