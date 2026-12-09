% registration facts

% student(StudentID,StudentName)
% course(CourseID,CourseName, Credits)
% prerequisite(CourseID,PrerequisiteID)
% grade(StudentID,CourseID,Grade)

% Task 1.1 -- Represent knowledge using facts

% 4.1 Course information

course(cs101, introduction_to_programming, 3).
course(cs102, data_structures, 3).
course(cs201, computer_organization, 3).
course(cs301, operating_systems, 3).
course(cs302, artificial_intelligence, 3).
course(cs303, machine_learning, 3).
course(math101, college_mathematics, 3).
course(math201, linear_algebra, 3).
course(web101, web_development, 3).

% 4.2 Course Prerequisites

% prerequisite(cs101, None).
prerequisite(cs102, cs101).
prerequisite(cs201, cs101).
prerequisite(cs202, cs102).
prerequisite(cs301, cs102).
prerequisite(cs301, cs201).
prerequisite(cs302, cs102).
prerequisite(cs302, math201).
prerequisite(cs303, cs302).
prerequisite(cs303, math201).
% prerequisite(math101, None).
prerequisite(math201, math101).
% prerequisite(web101, None).

% 4.3 Student Academic Records

% students
student(s001, alice).
student(s002, bob).
student(s003, charlie).
student(s004, diana).

% grades - alice
grade(s001, cs101, 95).
grade(s001, cs102, 85).
grade(s001, math101, 90).
grade(s001, math201, 80).

% grades - bob
grade(s002, cs101, 75).
grade(s002, math101, 65).
grade(s002, cs102, 55).

% grades - charlie
grade(s003, cs101, 88).
grade(s003, cs102, 92).
grade(s003, cs201, 85).
grade(s003, math101, 78).
grade(s003, math201, 90).

% grades - diana
grade(s004, cs101, 50).
grade(s004, math101, 70).

% Task 1.2 -- Implement logical rules

passed(Student, Course) :- grade(Student, Course, Grade), Grade >= 60.
failed(Student, Course) :- grade(Student, Course, Grade), Grade < 60.
has_prerequisite(Course) :- prerequisite(Course, _).
missing_prerequisite(Student, Course, Prerequisite) :- prerequisite(Course, Prerequisite), \+ passed(Student, Prerequisite).
eligible(Student, Course) :- student(Student, _), course(Course, _, _), \+ passed(Student, Course), \+ missing_prerequisite(Student, Course, _).
classmate(Student1, Student2) :- grade(Student1, Course, _), grade(Student2, Course, _), Student1 \= Student2.

% Task 1.3 -- Recursive rules

required_before(Course, Prerequisite) :- prerequisite(Course, Prerequisite).
required_before(Course, Prerequisite) :- prerequisite(Course, Intermediate), required_before(Intermediate, Prerequisite).
